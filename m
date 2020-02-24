From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Mon, 24 Feb 2020 14:11:23 +0000
Message-ID: <80950.c590337389@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-590337389
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch The `-` seems to be the issue. The wrapper [applies `cut -d' ' -f2`](https://github.com/bazelbuild/bazel/blob/df329ce6a11ff0dd0888722220c4f7f5d0d288c2/scripts/packages/bazel.sh#L158-L167) to `bazel --version` which produces e.g. `2.0.0-` under nixpkgs. Note, looking for `bazel-real` is the fallback if no `bazel-<version>` is found. [This comment](https://github.com/bazelbuild/bazel/blob/df329ce6a11ff0dd0888722220c4f7f5d0d288c2/scripts/packages/bazel.sh#L19-L40) in the wrapper script explains the details. We could patch the wrapper script, another workaround may be to create a symlink `bazel-<version>` next to the wrapper that points to `bazel-real`.
