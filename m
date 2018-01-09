From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Tue, 09 Jan 2018 11:56:02 +0000
Message-ID: <32760.rc160387241@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.4a993515ab8e@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.4a993515ab8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r160387241
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/papis/default.nix b/pkgs/applications/office/papis/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  name = "papis-${version}";
> +  version = "v0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "alejandrogallo";
> +    repo = "papis";
> +    rev = version;

this could be e.g. `rev = "v${version}";`
