From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Mon, 30 Nov 2026 22:23:04 +0000
Message-ID: <594930.rc4746364221@nixpkgs.nixlore.dev>
In-Reply-To: <594930.patch.01fc2f5db747@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.patch.01fc2f5db747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4746364221
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130222304.bcZcYDGSlXvV8FZ_EDO0u9BNLvWsJgbvpAykjfG6wEk@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
>  
>    build-system = [
>      hatchling
>      hatch-vcs
>    ];
>  
> -  dependencies = [
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```

Python runtime dependencies should be added to `dependencies`, not `propagatedBuildInputs`. See https://nixos.org/manual/nixpkgs/unstable/#handling-dependencies and https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters.
