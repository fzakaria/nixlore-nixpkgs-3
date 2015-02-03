From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_progs: fix bash path
Date: Tue, 03 Feb 2015 11:37:13 +0000
Message-ID: <6109.c72636395@nixpkgs.nixlore.dev>
In-Reply-To: <6109@nixpkgs.nixlore.dev>
References: <6109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6109#issuecomment-72636395
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I thought the second version of this patch -- the one that replaced `/bin/bash` with the proper full path to the `bash` binary -- was nicer than this one, which relies on `$PATH`, for the following reasons:
1. The full `/nix/store/.../bin/bash` path would be recognized as a dependency, i.e. Nix would know that this package depends on `bash`. Now it doesn't know that.
2. It's not clear that users will have `bash` in `$PATH`. On NixOS, they almost certainly have, but users running Nix on some other host system may not have a `bash` binary. The original patch would have worked nonetheless, but this patch won't.

It's no big issue, though. Just my 2 cents.
