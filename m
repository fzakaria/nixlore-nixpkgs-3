From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Mon, 29 Oct 2018 08:53:50 +0000
Message-ID: <49283.rc228839207@nixpkgs.nixlore.dev>
In-Reply-To: <49283.rc228728342@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev> <49283.rc228728342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#discussion_r228839207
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

Sorry, I meant `mkEnableOption` it just takes one argument (the description) so that en tire enable block would just become:


```nix
{
  enable = mkEnableOption "Enables the solr service.";
}
```
