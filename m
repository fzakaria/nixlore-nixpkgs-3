From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Thu, 25 Jun 2026 06:18:19 +0000
Message-ID: <15162.c4796429158@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-4796429158
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the time being if anyone finds themselves here, I have added the recommended patch from #168306 to a fork and have a release for the gnome and plasma graphical ISOs: https://github.com/eureka-cpu/nixpkgs/releases

Releases use latest stable and check for changes monthly. They are released using ghcr because ISOs are too big and compression can't get them small enough, and I am too lazy to host them. Feel free to ping me in an issue there if you have problems.

Also fair warning, `broadcom_sta` is insecure, but I'm not aware of a better solution if it exists.

EDIT: ~Not currently working, will report back once I figure out why.~

Ok so I think gdm just doesn't want to play nice so Gnome is going straight to black screen. But plasma 6 does get you past that point, unfortunately though, adding the `broadcom_sta` settings from the manual don't seem to help. It still can't discover wifi networks.

I tried all of the tips here in this issue, and ultimately could not get the wifi to recognize any network. The only thing that has worked is using ethernet, but this could just be an issue with intel mac minis and perhaps this will still be useful for someone else.
