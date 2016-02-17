From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Wed, 17 Feb 2016 18:32:59 +0000
Message-ID: <9415.c185339943@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-185339943
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be missing something here as I'm not actually running NixOS, but, I'm not sure I follow why `mesa` has to be patched to look for it's dri libraries in _/run/opengl-driver{,-32}/lib_.

That is, say it was't patched and looked in the `$drivers` output instead.  Wouldn't this still work fine so long as the appropriate _libGL_ is symlinked into the _/run/..._ directory that is in `LD_LIBRARY_PATH`.

If it is the mesa one, then it would find its drivers in the `$drivers` output and if it was some proprietary one (NVIDIA/AMD) then it wouldn't care about the mesa dri drivers.
