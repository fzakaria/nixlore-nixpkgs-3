From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Tue, 27 Nov 2018 08:46:04 +0000
Message-ID: <50218.rc236565182@nixpkgs.nixlore.dev>
In-Reply-To: <50218.rc236068999@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev> <50218.rc236068999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#discussion_r236565182
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +    name = "gvisor-build-dependencies-${version}";
> +
> +    # The actual source
> +    src = patchedSource;
> +
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +    outputHash = "0430pn3q71r6pyxq32k2n1zhnp9hvs5mizvw3zy6zwrsv3fchdb6";

Okay, this is going to be _substantially_ more annoying than I'd expected.  After a bunch of digging, here's what I've found:

- `rules_go` uses some helper tools, which they [`go install`](https://github.com/bazelbuild/bazel-gazelle/blob/dfcaf2121aaa266dfe16646767b8ef805603898a/internal/go_repository.bzl#L240) into a synthetic repository
- Bazel creates `.marker` files to track whether repositories are up-to-date (and which is the vast majority of what differs between our two systems); these marker files appear to include the hash of the underlying files in the working tree.
- Since these are built using the regular `go` tooling, and inconsistent paths, they don't have a consistent output hash.
- Bazel will verify marker as part of the build process, so we can't patch these tools post-hoc (since this means the hashes in the marker files don't match and Bazel tries to re-download everything).

I'm honestly at a bit of a loss; here are my thoughts:
1. Try to get these tools building in a reproducible fashion (requires an upstream patch in `rules_go`)
2. Do something to fix these specific files; the inconsistency comes from a specific debug section in the output binaries (`.note.go.buildid`), so we could try to zero out that section.

Of the two, I'm going to try to do #1, since the second feels fragile to me. But overall, yeah, this is pretty annoying :unamused: 

(also, I thought about trying to build things with Nix itself, but unlike the *tonix utilities that other languages' package managers use, Bazel repository rules allow running arbitrary shell scripts, so I think we'll always have to run Bazel itself to fetch dependencies)
