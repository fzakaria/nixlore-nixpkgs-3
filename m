From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Tue, 18 Oct 2016 22:25:54 +0000
Message-ID: <19663.c254657478@nixpkgs.nixlore.dev>
In-Reply-To: <19663@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#issuecomment-254657478
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work. Obviously this should not be part of `services.xserver`, but fixing this is a whole other issue. So it's probably ok for now.

Another thing:
At least GDM decides which session (x or wayland) is needed by looking at the **path** of the `.desktop` file. If I remember correctly, support for `GDM-Session-Type` (or similar) was dropped again.

I would really appreciate it, if you tested this with gdm 3.22 from #19081 which itself uses wayland instead of X and see if it works. I might give it a shot myself when I find time.
