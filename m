From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroku fails to run due to invalid interpreter
Date: Mon, 12 Sep 2016 08:58:50 +0000
Message-ID: <15262.c246288095@nixpkgs.nixlore.dev>
In-Reply-To: <15262@nixpkgs.nixlore.dev>
References: <15262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15262#issuecomment-246288095
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a PR #18532 that should fix it, but until https://github.com/NixOS/patchelf/issues/66 is fixed, we cannot patch the downloaded binary.

If you want a temporary workaround, create a symlink in `/lib64` to `/nix/store/whatever-glibc-is-called-glibc-2.24/lib/ld-linux-x86-64.so.2`.
