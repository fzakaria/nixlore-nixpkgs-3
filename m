From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opensmtpd: 5.7.3p2 -> 5.9.2p1
Date: Sun, 22 May 2016 20:31:55 +0000
Message-ID: <15630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15630
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used this VM to test it:
``` nix
{ config, pkgs, lib, ... }:

let
  ipv6          = true;
  hostName      = "mxtest";
  fullHostName  = "${hostName}.test-domain.org";
in {
  users.extraUsers.root.openssh.authorizedKeys.keys = lib.splitString "\n" (builtins.readFile (builtins.getEnv "HOME" + "/.ssh/authorized_keys"));

  services = {
    openssh.enable = true;

    opensmtpd = {
      enable = true;
      serverConfiguration = ''
        table creds file:/${pkgs.writeText "creds" "blah notapassword"}
        table vdoms file:/${pkgs.writeText "vdoms" "test-domain.org"}
        table vmap  file:/${pkgs.writeText "vmap"  "a@test-domain.org b"}

        pki ${fullHostName} certificate  "/etc/smtpd-tls/${fullHostName}.crt"
        pki ${fullHostName} key          "/etc/smtpd-tls/${fullHostName}.key"

        listen on 0.0.0.0          tls                      pki ${fullHostName} tag inbound
        ${lib.optionalString ipv6 ''
        listen on ::               tls                      pki ${fullHostName} tag inbound
        ''}
        listen on 0.0.0.0 port 587 tls-require auth <creds> pki ${fullHostName} tag outbound

        accept tagged outbound from local for any relay                       hostname ${fullHostName}
        accept                 from local for any relay as "@${fullHostName}" hostname ${fullHostName}
        accept                 from any for domain <vdoms> virtual <vmap>
      '';
    };
  };

  systemd.services.opensmtpd.preStart = ''
    mkdir -m 700 -p /etc/smtpd-tls
    pushd /etc/smtpd-tls >/dev/null

    if [ -f "${fullHostName}".crt ] && [ -f "${fullHostName}".key ]
    then
      echo "Certificate already exists, not generating new one."
    else
      echo "No certificate found, generating new one:"
      export RANDFILE="$PWD/.rnd"

      ${pkgs.openssl.bin}/bin/openssl req \
        -new -batch -x509 -nodes \
        -newkey rsa:4096 \
        -days   1095 \
        -keyout "${fullHostName}".key \
        -out    "${fullHostName}".crt \
        -subj   "/CN=${fullHostName}"

      chmod 400 "${fullHostName}".key
      chmod 444 "${fullHostName}".crt
      rm -vf "$RANDFILE"
    fi

    popd >/dev/null
  '';

  networking = {
    inherit hostName;
    firewall.enable = false;
  };
}
```
```
$ nix-build -I nixos-config=./test-configuration.nix '<nixpkgs/nixos>' -A vm && QEMU_NET_OPTS="hostfwd=tcp::20000-:22,hostfwd=tcp::2525-:25" ./result/bin/run-*-vm
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15630
base-commit: 0e54c749114b79f6be78486086f5829b176fcba8
