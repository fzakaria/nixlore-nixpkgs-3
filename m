From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ogdf: init at 2020.02
Date: Tue, 18 Feb 2020 23:09:07 +0000
Message-ID: <80143.rc380990333@nixpkgs.nixlore.dev>
In-Reply-To: <80143.rc380978259@nixpkgs.nixlore.dev>
References: <80143@nixpkgs.nixlore.dev> <80143.rc380978259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80143#discussion_r380990333
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogdf/default.nix b/pkgs/development/libraries/ogdf/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "catalpa-202002";
> +    sha256 = "0drrs8zh1097i5c60z9g658vs9k1iinkav8crlwk722ihfm1vxqd";
> +  };
> +
> +  hardeningDisable = [ "all" ];

Yes, I weakened it from `all` to `format`, and added a comment on where this became relevant. 
Thanks for checking this.
