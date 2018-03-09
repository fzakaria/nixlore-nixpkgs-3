From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: 16.01 -> 17.12, fix build
Date: Fri, 09 Mar 2018 20:03:02 +0000
Message-ID: <36666.rc173553806@nixpkgs.nixlore.dev>
In-Reply-To: <36666.patch.58b7f17a0f9e@nixpkgs.nixlore.dev>
References: <36666@nixpkgs.nixlore.dev> <36666.patch.58b7f17a0f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36666#discussion_r173553806
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/codeblocks/default.nix b/pkgs/applications/editors/codeblocks/default.nix
> @@ -6,12 +6,12 @@ with stdenv.lib;
> [...]
> -  version = "16.01";
> +  version = "17.12";
>    pname = "codeblocks";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/codeblocks/Sources/${version}/codeblocks_${version}.tar.gz";
> -    sha256 = "00sskm91r20ywydwqwx6v7z3nwn9lyh5297c5wp3razldlh9vyrh";
> +    url = "https://downloads.sourceforge.net/codeblocks/codeblocks_${version}.tar.xz";

I just tried again and it works now. Some transient failure I guess. Reverting back to original URL.
