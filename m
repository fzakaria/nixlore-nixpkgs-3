From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bashSnippets: init at 1.12.0
Date: Sat, 15 Jul 2017 20:23:08 +0000
Message-ID: <27408.rc127592244@nixpkgs.nixlore.dev>
In-Reply-To: <27408.rc127591285@nixpkgs.nixlore.dev>
References: <27408@nixpkgs.nixlore.dev> <27408.rc127591285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27408#discussion_r127592244
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bashSnippets/default.nix b/pkgs/applications/misc/bashSnippets/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alexanderepstein";
> +    repo = "Bash-Snippets";
> +    rev = "v${version}";
> +    sha256 = "0kx2a8z3jbmmardw9z8fpghbw5mrbz4knb3wdihq35iarcbrddrg";
> +  };
> +
> +  propagatedBuildInputs = [

I thought about that, but:
- The dependencies are pretty minimal, the only thing I could image not being installed already is mvp
- This is the perfect opportunity for Nix to show that it can actually manage dependencies well and that you can expect the commands you just installed to work

I also thought about enabling the user to install each snippet separately, but I think this would be more work than it's worth.

What do you think of just adding mvp as an optional component?
