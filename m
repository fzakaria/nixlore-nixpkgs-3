From: "jcpetruzza" <jcpetruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terraform and terragrunt fail to build on darwin
Date: Mon, 25 Mar 2019 21:57:28 +0000
Message-ID: <58297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58297
X-GitHub-Login: jcpetruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`terraform` fails on darwin since the the `libvirt` plugin is not supported there. One can workaround this by restricting the set of plugins with `terraform.withPlugins (...)`. However, `terragrunt` uses `terraform.full` and will fail for the same reason. Couldn't workaround this one easily.

### Steps to reproduce

On Darwin: `nix-env -iA nixpkgs.terragrunt`

## Technical details

Seen at work, can paste the output of  `nix-shell -p nix-info --run "nix-info -m"` later if needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58297
