From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FUSE fs types don't work with systemd mount units
Date: Sun, 08 Jan 2017 06:26:05 +0000
Message-ID: <21748.c271133115@nixpkgs.nixlore.dev>
In-Reply-To: <21748@nixpkgs.nixlore.dev>
References: <21748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21748#issuecomment-271133115
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual problem is not in mount(8) but in mount.fuse: https://github.com/libfuse/libfuse/blob/ac25c153691faea65cbfc1b0781b8b0dab3f4b29/util/mount.fuse.c#L228
