From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix where Vulkan validation layer JSON files are placed by the nixpkgs install phase
Date: Sat, 23 Jun 2018 19:37:32 +0000
Message-ID: <38316.c399703167@nixpkgs.nixlore.dev>
In-Reply-To: <38316@nixpkgs.nixlore.dev>
References: <38316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38316#issuecomment-399703167
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know why these are installed into `/share/`: because if you install into `systemPackages` it is almost for sure that `/share` is in `pathsToLink`, and `/etc` is quite likely to be missing. I think it is safer to copy to `/etc`, as you do, but symlink to `/share` for now and then evaluate the options; unless you want to test this with global installation.
