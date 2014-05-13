From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix shell on containers, preserve session
Date: Tue, 13 May 2014 17:13:40 +0000
Message-ID: <2215.c42984031@nixpkgs.nixlore.dev>
In-Reply-To: <2215@nixpkgs.nixlore.dev>
References: <2215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2215#issuecomment-42984031
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using lxc, it's more constrained by default as systemd-nspawn. I pretty
wonder how nixos is going to work inside docker, which seems to be even
more constrained.

On Tue, May 13, 2014 at 11:12 AM, lethalman notifications@github.comwrote:

> @offlinehacker https://github.com/offlinehacker maybe you are using
> systemd-nspawn from your shell. Try instead to create a systemd service
> which uses systemd-nspawn. The reason is that systemd has audit capability
> for modifying loginuid, whereas your shell doesn't.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2215#issuecomment-42933163
> .
