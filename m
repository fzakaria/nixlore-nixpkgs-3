From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 19 Nov 2019 16:11:23 +0000
Message-ID: <53599.c555579680@nixpkgs.nixlore.dev>
In-Reply-To: <53599@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#issuecomment-555579680
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi I've repackaged `poetry` with `poetry2nix` in https://github.com/adisbladis/poetry2nix/tree/master/pkgs/poetry (1.0.0b5).

This fixes a bunch of issues that this package currently has:
- It doesn't propagate `PYTHONPATH` 
This ensures that things building with poetry as a PEP518(`pyproject.toml`) `build-system` will not get a mix of dependencies from your `pyproject.toml` and nixpkgs `poetry`.
It does this by using a similar "vendoring" approach as the official poetry installer does.
- `build-system` is a first class supported thing
Poetry is injected into the build if it's defined as a `build-system`
- It does not require overriding any modules from `python-packages.nix`
A unique coherent package set is created for every leaf package, thus avoiding conflicts between dependencies.
- It's dynamic and builds from `pyproject.toml`/`poetry.lock`.
This makes packaging things much easier, a typical Poetry project packaged looks something like:
``` nix
poetry2nix.mkPoetryPackage {
  inherit python;
  pyproject = ./pyproject.toml;
  poetryLock = ./poetry.lock;
  src = fetchFromGitHub {
    owner = "sdispater";
    repo = "poetry";
    rev = "1.0.0b5";
    sha256 = "1l7vd233p9g8sss5cxl6rm6qyf55ahbb9sw7zm3sd5xchcsiyday";
  };
}
```

I intend to get this into nixpkgs as soon as Poetry releases a 1.0.
