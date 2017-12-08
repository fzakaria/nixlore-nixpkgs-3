From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-i3ipc: init at 1.3.0
Date: Fri, 08 Dec 2017 16:53:55 +0000
Message-ID: <32030.rc155823452@nixpkgs.nixlore.dev>
In-Reply-To: <32030.patch.cf2c587ddb4b@nixpkgs.nixlore.dev>
References: <32030@nixpkgs.nixlore.dev> <32030.patch.cf2c587ddb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32030#discussion_r155823452
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "acrisci";
> +    repo = "i3ipc-python";
> +    rev = "refs/tags/v${version}";
> +    inherit sha256;
> +    fetchSubmodules = true; # Fetching by tag does not work otherwise

seems to fetch just fine here without. Note also that `refs/tags` can be dropped.
