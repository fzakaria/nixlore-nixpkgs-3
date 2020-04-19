From: "ari-becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to run `terraform login`
Date: Sun, 19 Apr 2020 10:24:17 +0000
Message-ID: <85544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85544
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Run `terraform login`. After Terraform opens the browser so that the user can create an API token on `app.terraform.io`, I get the following error:
```text
Error: Failed to retrieve token: failed turning off console echo for password entry:
        no such file or directory
```
**To Reproduce**
Steps to reproduce the behavior:
1. Create a Terraform project with:
```tf
terraform {
  backend "remote" {
    hostname = "app.terraform.io"
    # project-specific configuration omitted
  }
}
```
2. Run `terraform login`

**Expected behavior**
The `terraform login` call to succeed.

**Additional context**
The root of the issue is the vendored `bgentry/speakeasy` dependency which hard-codes a reference to `/bin/stty` in order to turn off console echo: https://github.com/hashicorp/terraform/blob/92d6a30bb4e8fbad0968a9915c6d90435a4a08f6/vendor/github.com/bgentry/speakeasy/speakeasy_unix.go#L19

Obviously, this causes Nix-specific issues.

**Notify maintainers**

@zimbatm
@zimbatm
@peterhoeg
@kalbasit
@marsam
@babariviere

**Metadata**
```text
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.09pre217446.ddf87fb1baf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(ari): `""`
 - channels(root): `"nixos-20.09pre217446.ddf87fb1baf, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- terraform
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85544
