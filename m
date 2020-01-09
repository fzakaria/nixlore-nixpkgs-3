From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Thu, 09 Jan 2020 06:23:16 +0000
Message-ID: <70138.rc364575049@nixpkgs.nixlore.dev>
In-Reply-To: <70138.patch.9e97e6484722@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev> <70138.patch.9e97e6484722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#discussion_r364575049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -326,7 +332,7 @@ rec {
>  
>        # Apply the 'apply' function to the merged value. This allows options to
>        # yield a value computed from the definitions
> -      value = if opt ? apply then opt.apply valueDefined else valueDefined;

We can drop the `valueDefined` binding above.
