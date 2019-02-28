From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages.nix: cleanup, remove `res.` (next stage super)
Date: Thu, 28 Feb 2019 04:28:55 +0000
Message-ID: <56119.rc261043113@nixpkgs.nixlore.dev>
In-Reply-To: <56119.rc258768284@nixpkgs.nixlore.dev>
References: <56119@nixpkgs.nixlore.dev> <56119.rc258768284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56119#discussion_r261043113
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4823,27 +4823,29 @@ in
>  
>    phodav = callPackage ../tools/networking/phodav { };
>  
> -  pinentry = callPackage ../tools/security/pinentry {
> +  pinentry-real = callPackage ../tools/security/pinentry {

i suppose this isn't so bad for now. Could you call it pinentry_gtk2 to a be a little more descriptive?
