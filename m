From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bashSnippets: init at 1.12.0
Date: Sat, 15 Jul 2017 19:36:25 +0000
Message-ID: <27408.rc127591539@nixpkgs.nixlore.dev>
In-Reply-To: <27408.rc127591285@nixpkgs.nixlore.dev>
References: <27408@nixpkgs.nixlore.dev> <27408.rc127591285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27408#discussion_r127591539
X-GitHub-Login: joachifm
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

To elaborate, patching in this case would involve substituting e.g., `curl` with `${curl}/bin/curl` or patch in `PATH=${makeBinPath [ curl ... ]}:$PATH` at the top of the source file.
