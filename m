From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: mkdir /run/user/0
Date: Sat, 07 May 2016 00:07:17 +0000
Message-ID: <14759.c217590823@nixpkgs.nixlore.dev>
In-Reply-To: <14759@nixpkgs.nixlore.dev>
References: <14759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14759#issuecomment-217590823
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I presume that path is coming from `XDG_RUNTIME_DIR`. It's not the first time that `nixos-install` gets confused inside the chroot due to some environment variables being inherited from the outside, maybe it'd be best to completely reset the environment.
