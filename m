From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-management: Don't enable acpid.
Date: Mon, 17 Mar 2014 22:27:12 +0000
Message-ID: <1962.c37878913@nixpkgs.nixlore.dev>
In-Reply-To: <1962@nixpkgs.nixlore.dev>
References: <1962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1962#issuecomment-37878913
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, the acpid scripts don't do anything. I don't know why some people were saying they're getting double suspends, it certainly isn't due to acpid.

I've added a commit which will enable acpid when nvidia driver is enabled. I've tested that...
- If nvidia is enabled then acpid is enabled (even if it's disabled in configuration.nix).
- If nvidia is not enabled then configuration.nix determines whether acpid is enabled.
