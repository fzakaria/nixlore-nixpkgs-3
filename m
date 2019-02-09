From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excelCompare: init at 0.6.1
Date: Sat, 09 Feb 2019 18:39:42 +0000
Message-ID: <55434.rc255308676@nixpkgs.nixlore.dev>
In-Reply-To: <55434.rc255269529@nixpkgs.nixlore.dev>
References: <55434@nixpkgs.nixlore.dev> <55434.rc255269529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55434#discussion_r255308676
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/excelCompare/default.nix b/pkgs/tools/text/excelCompare/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r bin $out/bin
> +    chmod 555 $out/bin/excel_cmp
> +    mv $out/bin/excel_cmp $out/bin/excel_cmp.sh
> +    makeWrapper $out/bin/excel_cmp.sh $out/bin/excel_cmp \
> +      --prefix PATH : ${lib.makeBinPath [ jdk ]}

Thanks for the review. In the example for makeWrapper, what am I supposed to put in place of `org.foo.Main`? I tried `com.ka.spreadsheet.diff.SpreadSheetDiffer` as is in the original `excel_cmp` startup script, but it results in `Error: Could not find or load main class .nix.store.3ykvmyv0ihvdpvxvdcivld3jf89blj83-ExcelCompare-0.6.1.share.excel_cmp.commons-digester-1.8.jar`.
