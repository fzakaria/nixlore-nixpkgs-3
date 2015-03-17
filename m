From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix TigerVNC
Date: Tue, 17 Mar 2015 19:05:01 +0000
Message-ID: <6852.c82535388@nixpkgs.nixlore.dev>
In-Reply-To: <6852@nixpkgs.nixlore.dev>
References: <6852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6852#issuecomment-82535388
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of those builds is partially broken. The client works but the server won't start because even though the build spent a majority of time compiling the xserver code, the `Xvnc` output was not created. The reason is that the patching fails due to a incompatible version of xserver's source being used:

http://hydra.nixos.org/build/19971177/log#line-700

And it seems like `patch` returns 1 when it fails but that doesn't cause the postBuild phase to fail. Would a `set -e` fix that?
