From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: files modified time are lost
Date: Fri, 28 Feb 2020 14:08:43 +0000
Message-ID: <54955.c592528464@nixpkgs.nixlore.dev>
In-Reply-To: <54955@nixpkgs.nixlore.dev>
References: <54955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54955#issuecomment-592528464
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could allow passing a different value for [`mtime`](https://github.com/NixOS/nixpkgs/blob/8c1cb557c6dbd77281a2b16804310385faf27ca7/pkgs/build-support/docker/default.nix#L375).
That doesn't make the build impure, but does allow the caller to specify a better time.
