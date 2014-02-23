From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restart nscd (if running) when interface comes up
Date: Sun, 23 Feb 2014 09:35:26 +0000
Message-ID: <1814.c35827643@nixpkgs.nixlore.dev>
In-Reply-To: <1814@nixpkgs.nixlore.dev>
References: <1814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1814#issuecomment-35827643
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would a reload be sufficient? I have problems with nscd and NetworkManager
atm and if I reload things tend to be fixed.
On 23 Feb 2014 03:08, "Thomas Tuegel" notifications@github.com wrote:

> DNS entries can become stale when switching networks. We need to
> invalidate nscd's hosts cache when a new network (interface) comes up. The
> simplest way to do this on NixOS is to simply restart the nscd service.
> This is what other distros running NetworkManager do; see e.g.
> 
> ## http://lists.freedesktop.org/archives/systemd-devel/2012-April/004877.html
> 
> You can merge this Pull Request by running
> 
>   git pull https://github.com/ttuegel/nixpkgs networkmanager
> 
> Or view, comment on, or merge it at:
> 
>   https://github.com/NixOS/nixpkgs/pull/1814
> Commit Summary
> - Restart nscd (if running) when interface comes up
> 
> File Changes
> - _M_ nixos/modules/services/networking/networkmanager.nixhttps://github.com/NixOS/nixpkgs/pull/1814/files#diff-0(10)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/1814.patch
> - https://github.com/NixOS/nixpkgs/pull/1814.diff
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1814
> .
