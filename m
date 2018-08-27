From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Mon, 27 Aug 2018 08:59:51 +0000
Message-ID: <45637.rc212910239@nixpkgs.nixlore.dev>
In-Reply-To: <45637.rc212822217@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev> <45637.rc212822217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#discussion_r212910239
X-GitHub-Login: Profpatsch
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

Yes, this should stay `abort`.
