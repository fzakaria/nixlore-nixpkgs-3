From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Mon, 17 Feb 2020 09:39:11 +0000
Message-ID: <79900.rc380073141@nixpkgs.nixlore.dev>
In-Reply-To: <79900.rc379937695@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.rc379937695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r380073141
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
> @@ -0,0 +1,28 @@
> [...]
> +, newScope
> +, overrides ? (self: super: {})
> +}:
> +
> +let
> +  packages = self:
> +    let
> +      callPackage = newScope self;

I’m sorry, I was in a bad mood yesterday and did this review against my better judgement. I should do better than that.

We should use the approach in this PR because of two reasons:

1) It’s the default, with precedence set by `haskellPackages` and `pythonPackages`. There’s a lot of value in regularity, even if the usability or design is not the greatest.
2) There hasn’t been a better approach so far.
