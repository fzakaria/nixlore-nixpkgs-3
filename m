From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlEX: mark as broken
Date: Sun, 09 Sep 2018 20:47:07 +0000
Message-ID: <46369.rc216169669@nixpkgs.nixlore.dev>
In-Reply-To: <46369.rc216131829@nixpkgs.nixlore.dev>
References: <46369@nixpkgs.nixlore.dev> <46369.rc216131829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46369#discussion_r216169669
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pdf2htmlEX/default.nix b/pkgs/tools/typesetting/pdf2htmlEX/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      license     = licenses.gpl3Plus;
>      maintainers = [ maintainers.taktoa ];
>      platforms   = with platforms; linux;
> +    broken      = true; # 2018-09-08

I think having the information as a comment is vastly more useful. When somebody in the future wonders "why is this broken? can I maybe fix this?" they can just check the comment, read the explanation and check the linked sources. When the information is hidden in a comment message he *might* be able to find that with git-blame, but only if the code hasn't been moved around or heavily refactored since then.

I'm not exactly happy that @Mic92 merged this already, but the info in the commit message will do for now.
