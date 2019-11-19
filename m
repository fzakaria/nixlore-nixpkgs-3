From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: Adding archive.org mirror
Date: Tue, 19 Nov 2019 17:10:48 +0000
Message-ID: <73771.rc348055307@nixpkgs.nixlore.dev>
In-Reply-To: <73771.rc348045878@nixpkgs.nixlore.dev>
References: <73771@nixpkgs.nixlore.dev> <73771.rc348045878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73771#discussion_r348055307
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -59,7 +59,10 @@ let
>    src =
>      if stdenv.hostPlatform.system == "x86_64-linux" then
>        fetchurl {
> -        url = "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb";
> +        urls = [
> +          "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
> +          "https://web.archive.org/web/https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
> +        ];

There is some precedent for using this approach in https://github.com/NixOS/nixpkgs/issues/70155 and a few other places for unreliable upstreams. But yes, indeed the big question remains, what does this actually mean in legal terms for archive.org. Maybe @fpletz knows sth.

In general, longer term, I'd almost prefer if we would move out a lot of those nastier non-free things in some way that still allows the users to use nix to install it, but versions and urls and what not would not sth that we manage in the core repo (like NUR/flakes). Because otherwise either we keep chasing versions or deal with what we see here.
