From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terraform now always uses nix bundled providers
Date: Fri, 15 May 2020 11:45:57 +0000
Message-ID: <87884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87884
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since this commit: b5dc07a4b471e6f651af3b13e4bd841b6b3ea6ed
Added to master in this PR: #86442
Now in the unstable channel
Previous working commit: c59c4e358989ce49afd177e6899549fbb8f8bf7f

Terraform now always uses the nix bundled providers rather than using the vanilla behavior of downloading them from hashicorp releases on `terraform init`

**To Reproduce**
Steps to reproduce the behavior:
1. Install `terraform` built from the issue commit
2. Run `terraform init` on the sample terraform and verify it failed
3. Install `terraform` built from the working commit
4. Run `terraform init` on the sample terraform and verify it worked
```terraform
provider "google" {
  version = "~> 2.9.0"
}
```
**Expected behavior**

I'm working on a project that uses the v2 GCP/Google provider which isn't bundled. Before I could run `terraform init` just fine, now it says it couldn't find the plugin and wont download it due to either `--plugin-dir` or `--get-plugin=false` being set.

Checking out the previous commit `c59c4e358989ce49afd177e6899549fbb8f8bf7f` and installing that instead with `nix-env -f . -iA terraform` has fixed the issue and now terraform will download releases again.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Notify maintainers**

@zimbatm @peterhoeg @kalbasit @marsam @babariviere

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.40, NixOS, 20.09pre225673.8ba41a1e149 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"home-manager, nixos-20.09pre225673.8ba41a1e149, nixos-hardware"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: terraform
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87884
