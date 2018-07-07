From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Sat, 07 Jul 2018 17:58:33 +0000
Message-ID: <43018.c403232999@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403232999
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failure on x86_64-linux

So this was not an accident, but a sandbox restriction: the fetch derivation (configured with `fetchAttrs`) did not produce everything needed (in this case `io_bazel_rules_scala` directory is missing from `bazel-deps.deps` output), so the build derivation attempted to download it and was denied by the sandbox.
