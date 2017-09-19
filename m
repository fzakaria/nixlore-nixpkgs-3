From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcstool: init at 0.1.31
Date: Tue, 19 Sep 2017 09:31:22 +0000
Message-ID: <29533.rc139641530@nixpkgs.nixlore.dev>
In-Reply-To: <29533.rc139641190@nixpkgs.nixlore.dev>
References: <29533@nixpkgs.nixlore.dev> <29533.rc139641190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29533#discussion_r139641530
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcstool/default.nix b/pkgs/development/tools/vcstool/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  python35Packages.buildPythonApplication rec {
> +    name = "vcstool";
> +    version = "0.1.31";
> +    #no tests
> +    doCheck = false;
> +
> +    propagatedBuildInputs = with python35Packages; [ pyyaml ];
> +    src = fetchurl {

I switched to `fetchFromGithub` in my patch above to download the tests.
