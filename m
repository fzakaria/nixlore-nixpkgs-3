From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmapi: init at v0.0.7
Date: Sat, 29 Feb 2020 15:11:11 +0000
Message-ID: <74657.rc386034208@nixpkgs.nixlore.dev>
In-Reply-To: <74657.patch.c3f7cdb7cabc@nixpkgs.nixlore.dev>
References: <74657@nixpkgs.nixlore.dev> <74657.patch.c3f7cdb7cabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74657#discussion_r386034208
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/rmapi/default.nix b/pkgs/applications/office/rmapi/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +# import-from-derivation. For this reason, we have to manually copy the
> +# two files into nixpkgs.
> +# Reference:
> +# * https://discourse.nixos.org/t/is-importing-a-derivation-from-another-repository-bad-practice/5016/4?u=enteee
> +#  callPackage "${repo}/derivation.nix" {
> +
> +  callPackage ./derivation.nix {
> +    buildGoModule = super: buildGoModule (super // {

I'm not sure I understand what's "import from derivation", but I think the meaning is that using simply `buildGoModule` as is doesn't work?
