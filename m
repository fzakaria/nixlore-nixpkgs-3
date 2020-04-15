From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] macvim: 8.2.319 -> 8.2.539
Date: Wed, 15 Apr 2020 22:10:13 +0000
Message-ID: <85321.c614305247@nixpkgs.nixlore.dev>
In-Reply-To: <85321@nixpkgs.nixlore.dev>
References: <85321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85321#issuecomment-614305247
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took another look at the built product and the `Vim` binary links against Nix libSystem but the `MacVim` binary (compiled with Xcode) is linking against the OS-provided libraries. And I guess it's been this way all along.

I don't know if we should just give up and figure out how to make `Vim` use the system libSystem, or if we should fixup `MacVim` to link against Nix libSystem, or just ignore it since it doesn't really seem to matter.

Eventully we should look into using `xcbuild` to compile this stuff instead, now that we're no longer invoking `ibtool`, but I don't know if it will work.
