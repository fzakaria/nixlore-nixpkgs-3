From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix loading of library
Date: Tue, 03 Dec 2019 18:26:35 +0000
Message-ID: <74874.c561295384@nixpkgs.nixlore.dev>
In-Reply-To: <74874@nixpkgs.nixlore.dev>
References: <74874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74874#issuecomment-561295384
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of the reasons we prefer patches to environment variables is that env vars get inherited by child programs. This is especially bad with terminal emulator, which will be running other programs. LD_LIBRARY_PATH will take precedence over their DT_RUNPATH entries, which Nix heavily relies on.

I see, thanks for elaborating! I can confirm that the author's change fixes the issue, so I'd suggest I alter the patch to apply the librarie's changes on Linux only, then this should be good to go.

As the issue exists on release-19.09 as well (the libcanberra dependency was introduced somewhere in 0.14), I'd also do the backport :)
