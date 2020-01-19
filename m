From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages/ssb-room: init at 1.1.2
Date: Sun, 19 Jan 2020 19:06:54 +0000
Message-ID: <78037.rc368314676@nixpkgs.nixlore.dev>
In-Reply-To: <78037.rc368311005@nixpkgs.nixlore.dev>
References: <78037@nixpkgs.nixlore.dev> <78037.rc368311005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78037#discussion_r368314676
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition-v13.nix b/pkgs/development/node-packages/composition-v13.nix
> @@ -2,7 +2,7 @@
> 
>  {pkgs ? import <nixpkgs> {
>      inherit system;
> -  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-13_x"}:
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-8_x"}:

`node2nix` is called with the `--node-js-13` argument https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/generate.sh#L10, which according to https://github.com/svanderburg/node2nix/blob/master/bin/node2nix.js#L134 is not implemented yet...

@marsam did you created this file manually? Is anything special preventing us to upstream that to `node2nix`?
