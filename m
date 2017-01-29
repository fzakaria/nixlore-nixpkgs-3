From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Sun, 29 Jan 2017 17:18:20 +0000
Message-ID: <16654.c275929281@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275929281
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus Thanks, that argument makes sense to me. I'm currently testing this again on a clean instance to make sure the upgrade path works and I'm still getting some erros:

```
git clone  https://github.com/awakenetworks/nixpkgs
cd nixpkgs
git checkout parnell/setcap-wrappers

[root@test1:~/nixpkgs]# nixos-rebuild -I nixos=$PWD/nixos -I nixpkgs=$PWD switch
error: The option `security.setuidOwners' defined in `/root/nixpkgs/nixos/modules/misc/locate.nix' does not exist.
(use ‘--show-trace’ to show detailed location information)
```
