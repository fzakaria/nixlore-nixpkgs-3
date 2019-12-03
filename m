From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Tue, 03 Dec 2019 23:45:08 +0000
Message-ID: <68809.c561408529@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-561408529
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msteen took a look at both the `release-19.09` and `staging-19.09` branches, and they are missing LLVM 9, mesa 19.2, firmware-linux-nonfree 2019-09-23, so at the current rate it doesn't look like Navi10 will work very well on 19.09.

I would suggest using `nixos-unstable` and using the linux-drm-next kernel in #74717 (a few GPU hangs seem to be fixed for me with some of the newer commits in `drm-next`)
