From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: allow user to use other auth0 credentials
Date: Sun, 21 Oct 2018 15:00:59 +0000
Message-ID: <31730.rc226865988@nixpkgs.nixlore.dev>
In-Reply-To: <31730.patch.a5b882310f1a@nixpkgs.nixlore.dev>
References: <31730@nixpkgs.nixlore.dev> <31730.patch.a5b882310f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31730#discussion_r226865988
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -1,10 +1,17 @@
> -{ stdenv, newScope, makeWrapper, electron, xdg_utils, makeDesktopItem }:
> +{ stdenv, newScope, makeWrapper, electron, xdg_utils, makeDesktopItem
> +# These credentials are only for this derivation. If you want to get credentials
> +# for another distribution, go to https://auth0.com. If you want to reuse the same
> +# domain, drop a line at yegortimoshenko@gmail.com!
> +, auth0ClientID ? "0spuNKfIGeLAQ_Iki9t3fGxbfJl3k8SU"
> +, auth0Domain ? "nixpkgs.auth0.com" }:

@yegortimoshenko 
I get:

```
Callback URL mismatch.
The URL "https://nixpkgs.auth0.com/mobile" is not in the list of allowed callback URLs.
Please go to the Application Settings page and make sure you are sending a valid callback url from your application.
```

now when I login.
