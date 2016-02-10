From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi: embedded libsnappyjava.so has unresolvable dynamic link to libstdc++.so
Date: Wed, 10 Feb 2016 04:47:29 +0000
Message-ID: <12897.c182196193@nixpkgs.nixlore.dev>
In-Reply-To: <12897@nixpkgs.nixlore.dev>
References: <12897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12897#issuecomment-182196193
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd imagine we'd either have to extract the tarball, `patchelf` the contents, and then tar it up again, or perhaps just use a wrapper around the main `unifi` binaries, so that you don't need to modify the environment in the service.
