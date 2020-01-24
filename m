From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Fri, 24 Jan 2020 23:54:25 +0000
Message-ID: <75210.rc370890381@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc370843012@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc370843012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r370890381
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  meta = {
> +    description = "Kotatogram – experimental Telegram Desktop fork";
> +    longDescription = ''
> +      Unofficial desktop client for the Telegram messenger, based on Telegram Desktop.
> +      It contains some useful (or purely cosmetic) features, but they could be unstable. A detailed list is available here: https://kotatogram.github.io/changes
> +    '';
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

> Why just not to disable doCheck for aarch64?
The library is header-only and errors are from tests

I wasn't sure it the errors are actually from the tests (didn't have a closer look and I'm used that the tests run after the actual build - like with Makefiles or Python). Let's see if it works, if not I'll just disable it until someone can properly test and fix it.

And please add further comments on the other PR if we don't add the commit in this PR.
