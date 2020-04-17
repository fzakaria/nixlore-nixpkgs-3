From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_latest: 2.1.0 -> 3.0.0
Date: Fri, 17 Apr 2020 01:39:18 +0000
Message-ID: <85356.c614988121@nixpkgs.nixlore.dev>
In-Reply-To: <85356@nixpkgs.nixlore.dev>
References: <85356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85356#issuecomment-614988121
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tensorflow uses `bazel_0_26` and `bazel_0_29`, and I saw a PR for a version of tensorflow that uses `bazel_1`, is there one that uses `bazel_2`? Rather than adding a new bazel derivation for each bazel version regardless of whether other derivations are using them or not, wouldn't it make sense to only add versions that are used? So rather than leave `bazel_2` and add `bazel_3` now, then `bazel_4` etc, we can keep `bazel_latest` rolling, and add `bazel_2` when we update tensorflow to a version that needs `bazel_2`, `bazel_3` when we need that etc. And when we remove the last package that is using `bazel_0_26` we can remove that.

That way we don't add more and more bazel derivations with no clear way of reducing the number of them.
