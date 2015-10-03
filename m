From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-chrootenv: add /etc/os-release from host
Date: Sat, 03 Oct 2015 20:14:29 +0000
Message-ID: <10205.c145285028@nixpkgs.nixlore.dev>
In-Reply-To: <10205@nixpkgs.nixlore.dev>
References: <10205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10205#issuecomment-145285028
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen some programs/buildsystems that use different path lookups depending on /etc/os-release. Others just for information in logs, I guess.

The reason I stumbled upon this now, is because Yocto/OpenEmbedded checks if /etc/os-release indicates that it's being run on a "validated" OS. It throws a warning if it doesn't recognize the OS.
Of course, NixOS isn't a validated OS, so there will still be a warning. But now it'll say "NixOS" instead of "Unknown".

Further, if a (nix) FHS chroot is being used on e.g. Ubuntu, that will lead the system to incorrectly conclude that it _is_ running in a validated environment. But that's just something users need to keep in mind when using tricks such as chroot, or LD_PRELOAD (just to name something that can be used for "lying").
