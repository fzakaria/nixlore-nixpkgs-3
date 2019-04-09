From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codimd: js-sequence-diagrams: use git source rather than the NPM tarball
Date: Tue, 09 Apr 2019 05:59:11 +0000
Message-ID: <59194.rc273335001@nixpkgs.nixlore.dev>
In-Reply-To: <59194.rc273317982@nixpkgs.nixlore.dev>
References: <59194@nixpkgs.nixlore.dev> <59194.rc273317982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59194#discussion_r273335001
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix b/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix
> @@ -11,9 +11,11 @@ in
>      name = "js-sequence-diagrams";
>      packageName = "js-sequence-diagrams";
>      version = "1000000.0.6";
> -    src = pkgs.fetchurl {
> -      url = "https://registry.npmjs.org/js-sequence-diagrams/-/js-sequence-diagrams-1000000.0.6.tgz";
> -      sha1 = "e95db01420479c5ccbc12046af1da42fde649e5c";
> +    src = pkgs.fetchFromGitHub {
> +      owner = "Moeditor";

This isn't a random fork, this is basically the package we've used all the time, but now it's the git source rather than the (unpublished) NPM tarball.

I'm a bit hesitant to use `bramp/js-sequence-diagrams`, except for the package.json issue I'm not sure how much effort it'll take to get a working NPM build that is usable by `codimd`'s build process.
