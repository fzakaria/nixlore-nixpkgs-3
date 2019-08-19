From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bazel test shebangs
Date: Mon, 19 Aug 2019 12:32:34 +0000
Message-ID: <66723.rc315184974@nixpkgs.nixlore.dev>
In-Reply-To: <66723.rc314762733@nixpkgs.nixlore.dev>
References: <66723@nixpkgs.nixlore.dev> <66723.rc314762733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66723#discussion_r315184974
X-GitHub-Login: aherrmann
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

Done, it found one more instance of `#!/usr/bin/env bash` that I've now patched to use `customBash`. I've also pulled the `python` patching underneath `devtools` into the loop that already existed further down in the `postPatch` script.
