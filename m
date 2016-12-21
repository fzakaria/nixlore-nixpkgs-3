From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel is not supported on darwin
Date: Wed, 21 Dec 2016 08:14:42 +0000
Message-ID: <20579.c268462331@nixpkgs.nixlore.dev>
In-Reply-To: <20579@nixpkgs.nixlore.dev>
References: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579#issuecomment-268462331
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently do not see any user of the `extraBindMounts` arguments. That's why I would suggest the following change:
the nix function `buildFHSEnv` could take an argument called `bindMounts`. The default value of this list would be same as the current hard coded list in chroot-user.rb. Inside the ruby script `CHROOTENV_BINDS=` would then get the complete list of mounts instead of the current `CHROOTENV_EXTRA_BINDS=`.
