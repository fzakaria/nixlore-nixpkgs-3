From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitschemeX11: init at 9.2
Date: Fri, 29 Dec 2017 03:00:14 +0000
Message-ID: <33100.rc159020933@nixpkgs.nixlore.dev>
In-Reply-To: <33100.rc158986518@nixpkgs.nixlore.dev>
References: <33100@nixpkgs.nixlore.dev> <33100.rc158986518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33100#discussion_r159020933
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
> @@ -29,6 +30,8 @@ stdenv.mkDerivation {
>        sha256 = "0w5ib5vsidihb4hb6fma3sp596ykr8izagm57axvgd6lqzwicsjg";
>      };
>  
> +  buildInputs = if enableX11 then [xlibsWrapper] else [];

It'd be better to have `buildInputs` as a list so that additional build inputs may be added in an override. It also doesn't scale well, if this derivation ever needed another build input, it would have to switch back to `optionals`.
