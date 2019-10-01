From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.4.0 -> 0.5.0
Date: Tue, 01 Oct 2019 20:15:23 +0000
Message-ID: <70147.r295865036@nixpkgs.nixlore.dev>
In-Reply-To: <70147@nixpkgs.nixlore.dev>
References: <70147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70147#pullrequestreview-295865036
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

The `export HOME=$TMPDIR;` is a nice solution.  This is needed because part of the build is self-hosted, and it tries to use the freedesktop standards for the cache directory (`$HOME/.local/share/zig`). Setting HOME to TMPDIR during the build process is perfect. :+1:

Reviewed-by: andrewrk <andrewrk@users.noreply.github.com>
