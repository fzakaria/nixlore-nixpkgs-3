From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Sun, 16 Dec 2018 20:26:07 +0000
Message-ID: <52379.rc241994526@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc241993688@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc241993688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r241994526
X-GitHub-Login: 7c6f434c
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

```
if [[ $localLangs ]]; then
    langCodes=$(nix-instantiate --eval-only -E 'with import ../../../../ {config={}; overlays=[];};
               builtins.toString (builtins.attrNames (builtins.removeAttrs
                            tesseractLanguages [ "recurseForDerivations" "all" ])) ' | tr -d '"')
else
    langCodes=$(echo $(curl -s https://github.com/tesseract-ocr/tessdata/tree/$tessdataRev \
                       | grep -ohP "(?<=/)[^/]+?(?=\.traineddata)" | sort))
fi

for lang in $langCodes; do
  url = "https://github.com/tesseract-ocr/tessdata/raw/${tessdataRev}/${lang}.traineddata";
  echo "${lang} = $(nix-prefetch-url "$url" 2>/dev/null)"
done
```
