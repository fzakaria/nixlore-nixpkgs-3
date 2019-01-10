From: "nalbyuites" <nalbyuites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsanity: init at 0.2.9
Date: Thu, 10 Jan 2019 11:46:22 +0000
Message-ID: <53733.rc246729322@nixpkgs.nixlore.dev>
In-Reply-To: <53733.rc246674665@nixpkgs.nixlore.dev>
References: <53733@nixpkgs.nixlore.dev> <53733.rc246674665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53733#discussion_r246729322
X-GitHub-Login: nalbyuites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "markdrago";
> +    repo = "pgsanity";
> +    sha256 = "1imdgzh0nyq43w41wr62wx25wg45fjz3azwybsla81lxxp4rlvjg";
> +    inherit rev;
> +  };
> +
> +  doCheck = false;

@Ma27 Ah, I had [read this](https://nixos.org/nixpkgs/manual/#ssec-check-phase) in the manual and thought that it is disabled by default -

**doCheck**
```
Controls whether the check phase is executed. By default it is skipped, but if doCheck is set to true, the check phase is usually executed.
```
I suppose, then that this behaviour is overridden by the `buildPythonPackage` function as mentioned in [the Reference here](https://nixos.org/nixpkgs/manual/#interpreters).

I have enabled `checkPhase` now and the package builds normally as well with `nox-review`.
