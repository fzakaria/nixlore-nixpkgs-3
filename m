From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps2client: init at 2018-10-18
Date: Sun, 23 Dec 2018 02:42:30 +0000
Message-ID: <52396.rc243750876@nixpkgs.nixlore.dev>
In-Reply-To: <52396.patch.dd6742bece98@nixpkgs.nixlore.dev>
References: <52396@nixpkgs.nixlore.dev> <52396.patch.dd6742bece98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52396#discussion_r243750876
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ps2client/default.nix b/pkgs/applications/networking/ps2client/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ps2dev";
> +    repo  = "ps2client";
> +    rev = "92fcaf18aabf74daaed40bd50d428cce326a87c0";
> +    sha256 = "1rlmns44pxm6dkh6d3cz9sw8v7pvi53r7r5r3kgwdzkhixjj0cdg";
> +  };
> +

For purity reasons, the Makefile needs to be patched:

```suggestion
patchPhase = ''
   sed -i -e "s|-I/usr/include||g" -e "s|-I/usr/local/include||g" Makefile
'';
```
