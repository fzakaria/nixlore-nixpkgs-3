From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lift version restrictions on language-ecmascript inputs
Date: Thu, 02 Aug 2018 08:28:38 +0000
Message-ID: <44331.rc207141464@nixpkgs.nixlore.dev>
In-Reply-To: <44331.patch.afaaac243251@nixpkgs.nixlore.dev>
References: <44331@nixpkgs.nixlore.dev> <44331.patch.afaaac243251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44331#discussion_r207141464
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1125,4 +1125,6 @@ self: super: {
>    # Tests require a browser: https://github.com/ku-fpg/blank-canvas/issues/73
>    blank-canvas = dontCheck super.blank-canvas;
>    blank-canvas_0_6_2 = dontCheck super.blank-canvas_0_6_2;
> +
> +  language-ecmascript = doJailbreak super.language-ecmascript;

Please add a comment here why the jailbreak is needed. Something like:
```
# Needed because of testing-feat >=0.4.0.2 && <1.1
```
With that it's easier to know when we can remove the override again.
