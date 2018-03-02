From: "krofek" <krofek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vagrant fails to run
Date: Fri, 02 Mar 2018 16:33:51 +0000
Message-ID: <36227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36227
X-GitHub-Login: krofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

upon running vagrant the following error occurs:

`/nix/store/dns77vf9frhd2s2xvcdd47rs2l08nqin-ruby-2.4.3/lib/ruby/site_ruby/2.4.0/rubygems/dependency.rb:312:in `to_specs': Could not find 'hashicorp-checkpoint' (~> 0.1.5) - did find: [hashicorp-checkpoint-0.1.4] (Gem::MissingSpecVersionError)`

Updating https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/vagrant/gemset.nix with the following gems is needed to fix the problem

- hashicorp-checkpoint to 0.1.5
- net-ssh to 4.2.0

### Steps to reproduce

`vagrant`

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 18.03.git.3e0dc16 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3, nixpkgs-17.09pre105126.efe12d6658"`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36227
