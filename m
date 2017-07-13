From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Thu, 13 Jul 2017 23:32:17 +0000
Message-ID: <27319.rc127356562@nixpkgs.nixlore.dev>
In-Reply-To: <27319.patch.05f9db601abd@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev> <27319.patch.05f9db601abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#discussion_r127356562
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -71,8 +71,19 @@ rec {
> [...]
> +  # argument: a function that takes the final result and the `extend`
> +  # function as arguments, and returns a transformed result
> +  # (preferably one that contains the `extend` function). This is
> +  # mainly useful for getting to choose what to name the `extend`
> +  # function in the resulting attribute set. But it's also useful for
> +  # having an internal structure that extensions can see, but the user
> +  # facing code cannot.
> +  makeExtensibleWithInterface = interface: fext: interface

@cstrahan I need to write something longer up another time, but I want to close my PR in lieu of this generalization.
