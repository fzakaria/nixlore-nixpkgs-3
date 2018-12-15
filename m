From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSH AddressFamily set globally
Date: Sat, 15 Dec 2018 23:56:59 +0000
Message-ID: <52267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52267
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The following setting has no effect:

```
programs.ssh.extraConfig = ''
  Host foo.example.com
    AddressFamily inet
''
```

This is because the `AddressFamily` is set globally depending on whether the host is IPv6 capable [here](https://github.com/NixOS/nixpkgs/blob/9d724038141f0ff649ae5089d9692939376b4853/nixos/modules/programs/ssh.nix#L206). This line should be set after `programs.ssh.extraConfig`, otherwise it is not possible to override it for a specific host (first match wins). Perhaps the other options should be moved as well?

Alternatively, the `AddressFamily` line could only be set if it is not `any`, as that is the default. However, I don't think that is the right solution.

### Steps to reproduce

Insert the above snippet into `/etc/nixos/configuration.nix`, and try to connect to an IPv4 only server from an IPv6-capable client.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.86, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1676.7e88992a8c7"`
 - channels(kai): `"nixpkgs-19.03pre161900.61c3169a0e1"`
 - nixpkgs: `/home/kai/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52267
