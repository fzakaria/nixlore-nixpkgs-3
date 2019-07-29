From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow: libcuda not discovered.
Date: Mon, 29 Jul 2019 11:12:27 +0000
Message-ID: <65515.c515949291@nixpkgs.nixlore.dev>
In-Reply-To: <65515@nixpkgs.nixlore.dev>
References: <65515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65515#issuecomment-515949291
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't set `LD_LIBRARY_PATH=/run/opengl-driver/lib` any more - you can specify it on the command line for a workaround.

I'm not sure why it's not working, though. The fix is to use `patchelf` to fix the library path, but it's already been done:
https://github.com/NixOS/nixpkgs/blob/cf82a58eaeca886edf9d92e4a30d1a21609c27c1/pkgs/development/python-modules/tensorflow/bin.nix#L87-L95

Can you use `strace` to see which folders it's looking in?

cc @ambrop72

(It looks like `patchelf` also needs to be applied in `pkgs/development/python-modules/tensorflow/default.nix`, although nothing is using it AFAICT.)
