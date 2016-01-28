From: "setaphyte" <setaphyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM starts slowly when noto-fonts-cjk is installed
Date: Thu, 28 Jan 2016 18:20:49 +0000
Message-ID: <12648.c176319616@nixpkgs.nixlore.dev>
In-Reply-To: <12648@nixpkgs.nixlore.dev>
References: <12648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12648#issuecomment-176319616
X-GitHub-Login: setaphyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into this again, and I've found more information.
- The issue also affects SLiM and LightDM, although I thought LightDM was working. SDDM is not affected.
- All of these display managers show 100% CPU usage during startup.

The CPU usage seems to come from rebuilding the font cache. I ran `fc-cache --really-force --verbose` and it shows 100% CPU usage while building Noto, so it seems likely that fontconfig has something to do with the issue.
