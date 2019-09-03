From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastel: init at 0.5.3
Date: Tue, 03 Sep 2019 00:06:05 +0000
Message-ID: <67960.rc320057455@nixpkgs.nixlore.dev>
In-Reply-To: <67960@nixpkgs.nixlore.dev>
References: <67960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67960#discussion_r320057455
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastel-rs/default.nix b/pkgs/tools/misc/pastel-rs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0f54p3pzfp7xrwlqn61l7j41vmgcfph3bhq2khxh5apfwwdx9nng";
> +  };
> +
> +  cargoSha256 = "05yvlm7z3zfn8qd8nb9zpch9xsfzidrpyrgg2vij3h3q095mdm66";
> +
> +  meta = with stdenv.lib; {

You could have `lib` as an argument instead of `stdenv` at the top and use `with lib;` here
