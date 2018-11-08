From: "EdPrado4" <EdPrado4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to start docker service on nix vagrant VM
Date: Thu, 08 Nov 2018 13:56:33 +0000
Message-ID: <49904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49904
X-GitHub-Login: EdPrado4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hello, I'm trying to run docker inside a vagrant nix machine, but i'm not able to start docker service. I already enable virtualisation on configuration.nix file, created docker user and group, but I still get the `Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?.` message. When I try to run `systemctl status docker` I get `Unit docker.service could not be found.`. Is there any solution to this problem? many thanks in advance.

### Steps to reproduce
Start docker nix shell:
`nix-shell -p docker`

Test docker:
`docker run hello-world`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"i686-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.03.133352.19fc6daa537 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133352.19fc6daa537"`
 - channels(vagrant): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49904
