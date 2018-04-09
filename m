From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Mon, 09 Apr 2018 11:50:20 +0000
Message-ID: <38639.c379725220@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-379725220
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know the primary use case is for Mac users to test if some package they want to use but depends on packages marked Linux-only happens to work by chance. Sounds pretty useful to me.

Also I personally do stuff like `NIXPKGS_ALLOW_BROKEN=1 nix-build -A linux_rpi.src` to compute source hashes of RPi-specific stuff on my main machine, but apparently that doesn't need `NIXPKGS_ALLOW_BROKEN`, I thought it did...
