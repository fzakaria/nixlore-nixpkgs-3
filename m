From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fixes build with rust 1.33
Date: Sun, 10 Mar 2019 16:31:08 +0000
Message-ID: <57175.rc264047156@nixpkgs.nixlore.dev>
In-Reply-To: <57175.patch.42e99eb9a1f0@nixpkgs.nixlore.dev>
References: <57175@nixpkgs.nixlore.dev> <57175.patch.42e99eb9a1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57175#discussion_r264047156
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -92,6 +92,15 @@ let
>  
>    browserPatches = [
>      ./env_var_for_system_dir.patch
> +    (fetchpatch {

I do not think that these belong here. They do not apply to say `firefox-esr-60`. We are building a lot of different FireFox flavors from the same common expressions. The tor browsers also use this expression.

There is two ways I could see this work:
* Find a generic solution that works on "all" the flavors.
* Use a patch specific to the flavor. E.g. pull from the ESR repo when building the ESR version(s) etc..

I prefer the 2nd approach as that will allow us to remove that from specific versions without triggering rebuilds of all the others.
