From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Wed, 25 Apr 2018 19:56:48 +0000
Message-ID: <37401.rc184187137@nixpkgs.nixlore.dev>
In-Reply-To: <37401.rc184180115@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev> <37401.rc184180115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#discussion_r184187137
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -41,6 +41,9 @@ rec {
>  
>      isEfi          = map (family: { cpu.family = family; })
>                         [ "x86" "arm" "aarch64" ];
> +
> +    # Deprecated
> +    isArm = isAarch32;

And also for the principle of back-compat
