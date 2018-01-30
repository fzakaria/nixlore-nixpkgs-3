From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terraform_0_11-full@unstable: can't init providers if version = "> 0"
Date: Tue, 30 Jan 2018 14:30:15 +0000
Message-ID: <34423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34423
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't `terraform init` the `.terraform/plugins/` if a `version`'s been pinned.

EDIT: it actually thinks all the providers are on version 0.0.0 — is this supposed to be that way? Surely not.

### Steps to reproduce & technical details

    /tmp/sand-bEa % nix-shell -p nix-info --run "nix-info -m"
      - system: `"x86_64-linux"`
      - host os: `Linux 4.9.76, NixOS, 17.09.2731.92d088e891e (Hummingbird)`
      - multi-user?: `yes`
      - sandbox: `no`
      - version: `nix-env (Nix) 1.11.16`
      - channels(s): `"nixos-17.09-17.09.2875.c2b668ee726, unstable-18.03pre126020.931a0b8be80"`
      - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

    s|tmp/sand-bEa % nix-shell -I nixpkgs=$HOME/.nix-defexpr/channels/unstable -p terraform_0_11-full

    [nix-shell:/tmp/sand-bEa]$ rm -rf .terraform

    [nix-shell:/tmp/sand-bEa]$ te init

    Initializing provider plugins...

    Missing required providers.

    The following provider constraints are not met by the currently-installed
    provider plugins:

    * digitalocean (> 0)

    Terraform can automatically download and install plugins to meet the given
    constraints, but this step was skipped due to the use of -get-plugins=false
    and/or -plugin-dir on the command line.

    If automatic installation is not possible or desirable in your environment,
    you may manually install plugins by downloading a suitable distribution package
    and placing the plugin's executable file in one of the directories given in
    by -plugin-dir on the command line, or in the following directory if custom
    plugin directories are not set:
        terraform.d/plugins/linux_amd64

    [nix-shell:/tmp/sand-bEa]$ ls .terraform/
    plugin_path

    [nix-shell:/tmp/sand-bEa]$ cat main.tf
    provider "digitalocean" {
      token = ""
      version = "> 0"
    }

    [nix-shell:/tmp/sand-bEa]$ sed -i 's:>:=:' main.tf; cat main.tf
    provider "digitalocean" {
      token = ""
      version = "= 0"
    }

    [nix-shell:/tmp/sand-bEa]$ te init

    Initializing provider plugins...

    Terraform has been successfully initialized!

    You may now begin working with Terraform. Try running "terraform plan" to see
    any changes that are required for your infrastructure. All Terraform commands
    should now work.

    If you ever set or change modules or backend configuration for Terraform,
    rerun this command to reinitialize your working directory. If you forget, other
    commands will detect it and remind you to do so if necessary.

    [nix-shell:/tmp/sand-bEa]$ ls .terraform/
    plugin_path  plugins

    [nix-shell:/tmp/sand-bEa]$ cat .terraform/plugins/linux_amd64/lock.json
    {
      "digitalocean": "1a3bde760c3789ad144b748c39a87bb1aab3900e7c334d1a037a0a6bccd6e382"
    }

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34423
