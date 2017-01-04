From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] mitmproxy: 0.17.1 -> 1.0.2
Date: Wed, 04 Jan 2017 08:48:23 +0000
Message-ID: <21639.rc94546076@nixpkgs.nixlore.dev>
In-Reply-To: <21639.patch.e94bfe55c480@nixpkgs.nixlore.dev>
References: <21639@nixpkgs.nixlore.dev> <21639.patch.e94bfe55c480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21639#discussion_r94546076
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4122,15 +4122,20 @@ in {
> [...]
> +      repo = "construct";
> +      rev = "v${version}";
> +      sha256 = "1xfmmc5pihn3ql9f7blrciy06y2bwczqvkbcpvh96dmgqwc3wys3";
>      };
>  
>      propagatedBuildInputs = with self; [ six ];
>  
> +    doCheck = !isPy3k;

can you include a reason why
