From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert libs to a fixed-point
Date: Mon, 31 Jul 2017 11:21:37 +0000
Message-ID: <27797.rc130327881@nixpkgs.nixlore.dev>
In-Reply-To: <27797.rc130324983@nixpkgs.nixlore.dev>
References: <27797@nixpkgs.nixlore.dev> <27797.rc130324983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27797#discussion_r130327881
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -5,58 +5,127 @@
> [...]
>  
>      # back-compat aliases
>      platforms = systems.doubles;
> -  }
> +  };
> +in lib // (with lib; {}
>    # !!! don't include everything at top-level; perhaps only the most
>    # commonly used functions.

Oops leftover from when I was in the middle of the conversion. Fixed.
