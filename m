From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Wed, 29 Nov 2023 06:51:42 +0000
Message-ID: <80950.c1831315388@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1831315388
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seh You seem to expect that the wrapper script downloads the version you specify in the `.bazelversion` file or somehow makes it available automatically. That is not how this is supposed to work, you should use bazelisk for that.

> If instead I write "6.4.0" into the _.bazelversion_ file it works, because that version is already present in Nix's store.

Yes, so this works as designed. The original problem was that the script reported an error even when the versions matched.

The script does only support multiple versions if you install all versions side-by-side into the wrapper script's folder. This is never going to work for nixpkgs, as each package is living in a separate folder in the nix store (and we only have a single package for each major version anyway):
> ```
> # This wrapper only recognizes Bazel versions installed next to itself, thus
> # if you install this wrapper as /usr/bin/bazel, you'll have to install binaries
> # for individual Bazel binaries as e.g. /usr/bin/bazel-1.0.0.
> ```
