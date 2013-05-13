From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in multiple-output derivations
Date: Mon, 13 May 2013 14:05:30 +0000
Message-ID: <529.c17813483@nixpkgs.nixlore.dev>
In-Reply-To: <529@nixpkgs.nixlore.dev>
References: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529#issuecomment-17813483
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh? Symlinks across store paths? Aren't we talking about stripping in the build phase? The only symlinks you'd find there are symlinks like lib.so -> lib.so.0.0, right? Either way, the following find command only prints names of regular files (no symlinks), so it's a non-issue.

`find $out -type f \( -name "*.so" -o -perm -111 \) -print0 | xargs -0 ls -l`
