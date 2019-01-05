From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sat, 05 Jan 2019 21:03:02 +0000
Message-ID: <53261.rc245488593@nixpkgs.nixlore.dev>
In-Reply-To: <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r245488593
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "ledger-autosync";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "egh";
> +    repo = "ledger-autosync";
> +    rev = "d2c0e403b5a5cc8f312a0401210124eaf40a887b";

This repo has a tag `v1.0.0` so you can do
```suggestion
    rev = "v${version}";
```

This also makes updating a breeze.
