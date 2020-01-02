From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmousepasteblock: init at 1.0
Date: Thu, 02 Jan 2020 20:46:21 +0000
Message-ID: <76374.rc362623688@nixpkgs.nixlore.dev>
In-Reply-To: <76374.r337849105@nixpkgs.nixlore.dev>
References: <76374@nixpkgs.nixlore.dev> <76374.r337849105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76374#discussion_r362623688
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/xmousepasteblock/default.nix b/pkgs/tools/system/xmousepasteblock/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "XMousePasteBlock-1.0";
> +  src = fetchFromGitHub {
> +    owner = "milaq";
> +    repo = "XMousePasteBlock";
> +    sha256 = "0vidckfp277cg2gsww8a8q5b18m10iy4ppyp2qipr89771nrcmns";
> +    rev = "ef7887d75a38628b7c7990c426297beeb639b706";
> +  };
> +  patchPhase = ''

Actually,  
```
makeFlags = "PREFIX=$(out)";
```
would be even better (if it works :/).
