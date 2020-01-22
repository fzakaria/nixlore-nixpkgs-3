From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Wed, 22 Jan 2020 00:01:46 +0000
Message-ID: <75210.rc369308797@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc369306212@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc369306212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r369308797
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/Use-system-font-by-default.patch b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/Use-system-font-by-default.patch
> @@ -0,0 +1,21 @@
> [...]
> +
> + namespace {
> +@@ -209,7 +210,7 @@ rpl::producer<> UpdatedRecentEmoji() {
> +
> + QString gMainFont, gSemiboldFont, gMonospaceFont;
> + bool gSemiboldFontIsBold = false;
> +-bool gUseSystemFont = false;
> ++bool gUseSystemFont = Platform::IsLinux();

I noticed. But I feel like all the patches should be made into a PR for the kotatogram package, as that's probably what most Linux users want.

What I'm trying to say is, doing patches to the nix packages works, but if it's able to benefit the greater community, then the patches should go into master on the related project
