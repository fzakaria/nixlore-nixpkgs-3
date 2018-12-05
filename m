From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Wed, 05 Dec 2018 11:14:53 +0000
Message-ID: <44102.rc239024636@nixpkgs.nixlore.dev>
In-Reply-To: <44102.rc239016990@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev> <44102.rc239016990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#discussion_r239024636
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19712,12 +19712,22 @@ with pkgs;
> [...]
>  
> +  weechat = wrapWeechat weechat-unwrapped { };
> +
> +  weechat-matrix-bridge = callPackage ../applications/networking/instant-messengers/weechat-matrix-bridge {
> +    inherit (luaPackages) cjson;
> +  };
> +
> +  weechat-xmpp = callPackage ../applications/networking/instant-messengers/weechat-xmpp {};

Indeed, good catch! I didn't realise these had moved into weechatScripts. Thanks!
