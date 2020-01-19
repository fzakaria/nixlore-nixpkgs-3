From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg Cannot load libcuda.so.1
Date: Sun, 19 Jan 2020 22:04:18 +0000
Message-ID: <77834.c576052409@nixpkgs.nixlore.dev>
In-Reply-To: <77834@nixpkgs.nixlore.dev>
References: <77834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77834#issuecomment-576052409
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst It's not that simple, as it depends on the graphic / accelerator card being used, and we don't want to build a multitude of packages in all kinds of variations, which is why the "impure" `/run/opengl-driver(-32)/lib` is used to load whatever is enabled at runtime.

This obviously doesn't work on non-NixOS, as the location doesn't exist there.

One option for non-NixOS might be to use  https://github.com/guibou/nixGL. However, in general it's complicated, as the dynamic library used on the non-NixOS distro might be incompatible with the things built by NixOS.
