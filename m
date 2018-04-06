From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Fri, 06 Apr 2018 17:23:55 +0000
Message-ID: <38522.rc179823247@nixpkgs.nixlore.dev>
In-Reply-To: <38522.patch.bbb20324012a@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev> <38522.patch.bbb20324012a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#discussion_r179823247
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -59,7 +59,7 @@ rec {
>          };
>        };
>  
> -      closed = closeModules (modules ++ [ internalModule ]) ({ inherit config options; lib = import ./.; } // specialArgs);
> +      closed = closeModules (modules ++ [ internalModule ]) ({ inherit config options lib; } // specialArgs);

I'm not really sure why `lib` was not taken from the fixed point before here, seems like a logical thing to do and is necessary for getting the module system benefits out of this change.
