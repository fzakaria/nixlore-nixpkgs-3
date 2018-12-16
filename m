From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Sun, 16 Dec 2018 21:49:52 +0000
Message-ID: <52379.rc241997640@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc241993688@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc241993688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r241997640
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/get-language-hashes.sh b/pkgs/applications/graphics/tesseract/get-language-hashes.sh
> @@ -10,14 +14,29 @@
> [...]
> +else
> +    langCodes=$(echo $(curl -s https://github.com/tesseract-ocr/tessdata/tree/$tessdataRev \
> +                       | grep -ohP "(?<=/)[^/]+?(?=\.traineddata)" | sort))
> +    langCodesExpr="lib.splitString \" \" \"$langCodes\""
> +fi
> 
> -nixSrc=$(sed "s/TESSDATA_REV/$tessdataRev/" <<'EOF'
> +nixSrc=$(sed -e "s/TESSDATA_REV/$tessdataRev/" -e "s/LANGUAGE_CODES/$langCodesExpr/" <<'EOF'

Yep, that's infinitely more elegant, thanks for pointing it out! [Fixed.](https://github.com/NixOS/nixpkgs/pull/52379/commits/01e3738ddc40fe331649bad50bf2a27ebe3f82d5)
