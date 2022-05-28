From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Sat, 28 May 2022 11:16:41 +0000
Message-ID: <3702.c1140241042@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-1140241042
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It shouldn’t be up to the user whether to enable lingering, it’s system/root policy. We can remove a lot of complexity if we only allow this from declarative user configs (aka just generate the linger directory and symlink it based on the config).

I think in logind's design it is the options KillUserProcesses, KillOnlyUsers and KillExcludeUsers which are system / root policy. A regular user is able to enable lingering for him/herself using loginctl enable-linger
