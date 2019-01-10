From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: tramp: detect wrapped gvfsd-fuse daemon
Date: Thu, 10 Jan 2019 19:13:00 +0000
Message-ID: <53763.c453217327@nixpkgs.nixlore.dev>
In-Reply-To: <53763@nixpkgs.nixlore.dev>
References: <53763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53763#issuecomment-453217327
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 the wrapper already sets `--argv0` (via [`wrapGAppsHook`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L45) -> [`wrapProgram`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L152)).

However, even if it didn’t it wouldn’t help because Tramp is specifically looking at the `comm` attribute, which comes from `/proc/<pid>/comm` which, as far as I can tell, could only be changed by the program that was `exec`ed.
