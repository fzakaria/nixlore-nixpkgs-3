From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 support on Jetson TX1
Date: Sat, 29 Jul 2017 19:20:14 +0000
Message-ID: <27602.c318852945@nixpkgs.nixlore.dev>
In-Reply-To: <27602@nixpkgs.nixlore.dev>
References: <27602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27602#issuecomment-318852945
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install image generator seems to put bad timestamps to the image. I've fixed that now (1d72474df7fa361d72a04d2a3ec4589b286ab6f2, didn't upload a new image though) but I suppose this can be used to repair an existing system:

````
mount -o remount,rw /nix/store
find /nix/store/ -printf '%T@ %p\n' | grep -v '^1\.0' | cut -d' ' -f2- | xargs touch -c -h -d @1
reboot
````
