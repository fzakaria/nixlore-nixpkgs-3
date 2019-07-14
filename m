From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Sun, 14 Jul 2019 22:08:42 +0000
Message-ID: <64716.c511239359@nixpkgs.nixlore.dev>
In-Reply-To: <64716@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#issuecomment-511239359
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so you mean you just skip the final `bdist_wheel` as it was done previously? I actually changed that on purpose, so that we can unify the binary and source builds. That way we wouldn't have all the duplication between `default.nix` and `bin.nix`.

I don't think the `bdist_wheel` step alone was responsible for the build failures, but who knows.
