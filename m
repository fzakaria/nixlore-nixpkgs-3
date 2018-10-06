From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver.displayManager.job.execCmd' is defined multiple times
Date: Sat, 06 Oct 2018 14:00:01 +0000
Message-ID: <47945.c427575991@nixpkgs.nixlore.dev>
In-Reply-To: <47945@nixpkgs.nixlore.dev>
References: <47945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47945#issuecomment-427575991
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the system is trying to enable botth `gdm` and `sddm` which doesn't work. Probably related to https://github.com/NixOS/nixpkgs/pull/30890. What's your `services.xserver` config? Specifically `desktopManager` and `displayManager`.
