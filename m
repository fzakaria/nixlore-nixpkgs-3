From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Mon, 18 Sep 2017 13:13:48 +0000
Message-ID: <29366.c330215722@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#issuecomment-330215722
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think a mail server is hard to abstract away, our WIP mail server takes quite a different approach in some parts and I'm not sure very opinionated configs belong into nixpkgs. We have stuff like this for our monitoring, which fetches all configs from nixops `resources.machines` and then generates our monitoring from that. (https://github.com/mayflower/nixos-modules/blob/master/monitoring/default.nix) That is something I cannot imagine being integrated into nixpkgs either and this seems similar to me.

But we might want to establish some best practices on how to easily integrate this kind of extra modules into your own config. We are currently doing this, but needs updating the hash on change, but by that makes sure that the modules are compatible to the deployment always:
```
$ cat mf-nixops/profile/base.nix 
{ ... }:
let
  # pkgs as an argument creates an infinite recursion
  pkgs = import <nixpkgs> {};
  modules = pkgs.fetchFromGitHub {
    owner = "mayflower";
    repo = "nixos-modules";
    rev = "a60aeba056b13ab9787fb0a417398c509f9a23b7";
    sha256 = "1ldxqhmgc8vd5yn1jix38q2m6hgx2nvkrhlpyn6vwfpzvci6s62h";
  };
in {
  imports = 
    # for development:
    #  (import <nixos-modules/module-list.nix>);
    (import "${modules}/module-list.nix");
}
```
