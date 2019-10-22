From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.missingno: init at 0.4.2
Date: Tue, 22 Oct 2019 21:34:16 +0000
Message-ID: <71717.rc337761256@nixpkgs.nixlore.dev>
In-Reply-To: <71717.rc337760999@nixpkgs.nixlore.dev>
References: <71717@nixpkgs.nixlore.dev> <71717.rc337760999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71717#discussion_r337761256
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/missingno/default.nix b/pkgs/development/python-modules/missingno/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, seaborn
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "missingno";
> +  version = "0.4.2";
> +
> +  src = fetchPypi {

they are important to ensure your package wont be broken by upstream dependencies, and I find that most science related packages like to break often.
