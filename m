From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flake8: fix strict mode
Date: Tue, 24 Oct 2017 01:23:44 +0000
Message-ID: <28932.rc146434002@nixpkgs.nixlore.dev>
In-Reply-To: <28932.patch.6658a7a1805d@nixpkgs.nixlore.dev>
References: <28932@nixpkgs.nixlore.dev> <28932.patch.6658a7a1805d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28932#discussion_r146434002
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flake8/default.nix b/pkgs/development/python-modules/pytest-flake8/default.nix
> @@ -16,6 +16,16 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # Fix pytest strict mode (pull request #24)
> +    # https://github.com/tholo/pytest-flake8/pull/24
> +    (fetchpatch {
> +      name = "fix-compatibility-with-pytest-strict-mode.patch";
> +      url = "https://github.com/tholo/pytest-flake8/commit/434e1b07b4b77bfe1ddb9b2b54470c6c3815bb1a.patch";
> +      sha256 = "0idwgkwwysx2cibnykd81yxrgqzkpf42j99jmpnanqzi99qnc3wx";
> +    })

this pull request was merged now.
