From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Sun, 26 Aug 2018 11:06:46 +0000
Message-ID: <45637.rc212822217@nixpkgs.nixlore.dev>
In-Reply-To: <45637@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#discussion_r212822217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/default.nix b/default.nix
> @@ -2,7 +2,7 @@ let requiredVersion = import ./lib/minver.nix; in
>  
>  if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
>  
> -  abort ''
> +  throw ''

Is this maybe a special case? Some commands like `nix-env -qa` will silently ignore `throw` as it issues an assertion error while `abort` will result in an evaluation error.
