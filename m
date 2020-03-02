From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmapi: init at v0.0.7
Date: Mon, 02 Mar 2020 20:59:37 +0000
Message-ID: <74657.rc386646636@nixpkgs.nixlore.dev>
In-Reply-To: <74657.rc386034208@nixpkgs.nixlore.dev>
References: <74657@nixpkgs.nixlore.dev> <74657.rc386034208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74657#discussion_r386646636
X-GitHub-Login: Enteee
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

No that's not what IFS means. I updated the pull request with a link to the wiki which explains IFS derivations. I am nor 100% sure if I should leave this comment or if I should get rid of it entirely.
