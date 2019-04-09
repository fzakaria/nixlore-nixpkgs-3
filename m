From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codimd: js-sequence-diagrams: use git source rather than the NPM tarball
Date: Tue, 09 Apr 2019 04:05:02 +0000
Message-ID: <59194.rc273317982@nixpkgs.nixlore.dev>
In-Reply-To: <59194.patch.c68bc1821395@nixpkgs.nixlore.dev>
References: <59194@nixpkgs.nixlore.dev> <59194.patch.c68bc1821395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59194#discussion_r273317982
X-GitHub-Login: marsam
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

IIUC we can't use upstream directly because their [package.json](https://github.com/bramp/js-sequence-diagrams/blob/5cd8f76d0861f0845599ab65dd856e5dbff73e47/package.json) is missing the field "version", so instead of picking an arbitrary fork, what do you of think forking bramp/js-sequence-diagrams under your username and adding the `version` field?
