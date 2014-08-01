From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default RestartSec for xserver
Date: Fri, 01 Aug 2014 13:06:28 +0000
Message-ID: <3426.c50881446@nixpkgs.nixlore.dev>
In-Reply-To: <3426@nixpkgs.nixlore.dev>
References: <3426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3426#issuecomment-50881446
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

200ms is not good, it should be 0 ideally. I don't remember what the reason for 200 is. Probably to work around some races at boot time (like module loading).

If the issue is stopping an infinite restart loop, that's what `StartLimitInterval` and `StartLimitBurst` are for.
