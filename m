From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terraform.withPlugins does not work anymore
Date: Sat, 27 Oct 2018 22:59:37 +0000
Message-ID: <49316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49316
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`terraform.withPlugins`  does generate a wrapper script, but it doesn't fool terraform anymore
in thinking the plugins are installed


### Steps to reproduce

```
[arian@ryzen:~/Projects/infra]$ nix-shell -p 'terraform.withPlugins (p: [p.digitalocean])'

[nix-shell:~/Projects/infra]$ terraform plan
Plugin reinitialization required. Please run "terraform init".
Reason: Could not satisfy plugin requirements.

Plugins are external binaries that Terraform uses to access and manipulate
resources. The configuration provided requires plugins which can't be located,
don't satisfy the version constraints, or are otherwise incompatible.

1 error(s) occurred:

* provider.digitalocean: no suitable version installed
  version requirements: "(any version)"
  versions installed: none

Terraform automatically discovers provider requirements from your
configuration, including providers used in child modules. To see the
requirements and constraints from each module, run "terraform providers".


Error: error satisfying plugin requirements

```



## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.14, NixOS, 18.09.884.d96c7a35638 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.884.d96c7a35638"`
 - channels(arian): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49316
