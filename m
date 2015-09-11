From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Fri, 11 Sep 2015 20:33:36 +0000
Message-ID: <9415.c139655485@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-139655485
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After talking about this with @ttuegel for a while, we've established that the following works:
1. Install patchelf (`nix-env -i patchelf`)
2. Copy the system `libGL.so.1` (usually in `/usr/lib64`) somewhere, eg. `~/.libgl-shim/libGL.so.1`.
3. `patchelf --set-rpath /lib:/usr/lib:/lib64:/usr/lib64 ~/.libgl-shim/libGL.so.1` (adjust `lib` paths if necessary for your distribution)
4. Replicate other `libGL.so.*` symlinks that your system has, but in your `~/.libgl-shim`, and pointing to your modified copy.
5. Run `openarena` as follows: `LD_LIBRARY_PATH=~/.libgl-shim openarena`

This approach also seems automatable, and should work for other things that use makeWrapper :)

I'm still working on something, but once I've gotten further with that, I'll probably do a proper writeup of this on my blog or something.
