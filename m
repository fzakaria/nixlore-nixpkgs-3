From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Sat, 21 May 2022 14:46:33 +0000
Message-ID: <54707.c1133646200@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1133646200
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a use case against "build nix stuff completely in `/nix/store`" (it already builds the chroot directory there to be able to hardlink single-file store contents): `/nix` on SSDs. Some builds chew through massive amounts of memory, and produce only comparatively tiny outputs (some browsers and such come to mind), but building them on an SSD seems unwise. And afaik the build outputs already get put into `/nix/store` directly (as-in they get put into the chroot directory, then moved or such idk). But I'm also ok with the current state as-is (but I have 24GiB RAM + 24 GiB swap)...
