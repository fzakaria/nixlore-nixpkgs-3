From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memtest86-efi: init at 8.0
Date: Sun, 05 May 2019 09:01:55 +0000
Message-ID: <60967.rc281011818@nixpkgs.nixlore.dev>
In-Reply-To: <60967.patch.439a7552bd2e@nixpkgs.nixlore.dev>
References: <60967@nixpkgs.nixlore.dev> <60967.patch.439a7552bd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60967#discussion_r281011818
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86/default.nix b/pkgs/tools/misc/memtest86/default.nix
> @@ -1,32 +1,51 @@
> [...]
> +
> +    cp -r BOOT/* $out/
>    '';
>  
> -  meta = {
> +  meta = with lib; {
>      homepage = http://memtest86.com/;
> +    downloadPage = https://www.memtest86.com/download.htm;

Reminder: RFC45 is likely to be accepted soon. Meaning we will deprecate unquoted URL syntax.

```suggestion
    downloadPage = "https://www.memtest86.com/download.htm";
```
