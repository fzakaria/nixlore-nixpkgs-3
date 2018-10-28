From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Sun, 28 Oct 2018 00:52:26 +0000
Message-ID: <49283.rc228730969@nixpkgs.nixlore.dev>
In-Reply-To: <49283.rc228728342@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev> <49283.rc228728342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#discussion_r228730969
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/solr.nix b/nixos/modules/services/search/solr.nix
> @@ -6,142 +6,107 @@ let
> [...]
> -
> -in {
> +in
>  
> +{
>    options = {
>      services.solr = {
>        enable = mkOption {

I've never seen a service have .enable as mkEnable instead of mkOption. A quick search on github didn't show any instances either. Could you please elaborate possibly with a link to an example?
