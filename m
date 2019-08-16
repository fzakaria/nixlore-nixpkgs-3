From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bazel test shebangs
Date: Fri, 16 Aug 2019 15:08:34 +0000
Message-ID: <66723.rc314762733@nixpkgs.nixlore.dev>
In-Reply-To: <66723.patch.1987d860070d@nixpkgs.nixlore.dev>
References: <66723@nixpkgs.nixlore.dev> <66723.patch.1987d860070d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66723#discussion_r314762733
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/shebang-test.nix b/pkgs/development/tools/build-managers/bazel/shebang-test.nix
> @@ -0,0 +1,46 @@
> [...]
> +, bazelTest
> +, runLocal
> +, unzip
> +}:
> +
> +# Tests that all shebangs are patched appropriately.
> +# #!/usr/bin/... should be replaced by Nix store references.
> +# #!.../bin/env python should be replaced by Nix store reference to the python interpreter.

We should even test for `bin/env` if possible, these all indicate bugs if I’m not mistaken.
