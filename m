From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Sat, 18 Feb 2017 11:12:51 +0000
Message-ID: <22789.rc101890946@nixpkgs.nixlore.dev>
In-Reply-To: <22789.rc101083551@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.rc101083551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r101890946
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -32131,6 +32131,128 @@ EOF
> [...]
> +      mv pki-core.spec ${upstreamName}/specs/
> +    '';
> +
> +    sourceRoot = upstreamName;
> +
> +    preBuild = ''
> +      cd base/common/python
> +      unset SOURCE_DATE_EPOCH

I'm surprised to see you actually need to unset it yourself.
