From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Fri, 26 Apr 2019 15:18:41 +0000
Message-ID: <56265.c487095394@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-487095394
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current activation script, `systemd.tmpfiles.rules` can't be relied on to setup service dirs before a service starts up.

Demo:
Run a container with a single service `foo` that accesses a dir that's setup via `systemd.tmpfiles`:
```bash
sudo nixos-container destroy demo
read -d '' config <<EOF
systemd.tmpfiles.rules = [ "d /foo - - - - -" ];
systemd.services.foo = {
  serviceConfig.Type = "oneshot";
  script = "ls -al /foo";
  wantedBy = [ "multi-user.target" ];
};
EOF
echo 'import ((builtins.fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz) + "/nixos")' > /tmp/nixos-path.nix
sudo nixos-container create demo --nixos-path /tmp/nixos-path.nix  --config "$config"
sudo nixos-container start demo
sudo nixos-container run demo -- journalctl -u foo | cat
sudo nixos-container destroy demo
rm /tmp/nixos-path.nix
```
Result:
```
Apr 26 15:16:16 demo ...-unit-script-foo-start[286]: ls: cannot access '/foo': No such file or directory
```
The dir is not present when the service starts.
