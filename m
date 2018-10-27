From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Sat, 27 Oct 2018 22:25:43 +0000
Message-ID: <49283.rc228728342@nixpkgs.nixlore.dev>
In-Reply-To: <49283.patch.1b725def23dc@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev> <49283.patch.1b725def23dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#discussion_r228728342
X-GitHub-Login: andir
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

shoudln't this be using `mkEnable` instead?
