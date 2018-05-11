From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROS packaging
Date: Fri, 11 May 2018 15:55:13 +0000
Message-ID: <11713.c388405747@nixpkgs.nixlore.dev>
In-Reply-To: <11713@nixpkgs.nixlore.dev>
References: <11713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11713#issuecomment-388405747
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The helper one should use is [symlinkJoin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders.nix#L76). It does the symlink work. In addition to that, one may need additional wrapping to inform the gathered packages of their common home. The python tooling [does that](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrapper.nix#L28) by creating a wrapper script for each package in any ad hoc package set that sets `PYTHONHOME` before calling into the wrapped script.
