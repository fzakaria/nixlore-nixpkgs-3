From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: No device wait for ip address + test
Date: Tue, 17 May 2016 00:20:51 +0000
Message-ID: <9836.c219586511@nixpkgs.nixlore.dev>
In-Reply-To: <9836@nixpkgs.nixlore.dev>
References: <9836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9836#issuecomment-219586511
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that udev is just not available in containers and these device events can't get to systemd. I guess our networking module would need an overhaul to support running in containers. Maybe systemd-network support this?

As for this PR, I think we can close it and advise to use `networking.localCommands` manually instead for the time being.
