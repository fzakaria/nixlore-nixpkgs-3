From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to get latest grsecurity kernel on nixos-stable
Date: Wed, 23 Nov 2016 03:39:22 +0000
Message-ID: <20640.c262428670@nixpkgs.nixlore.dev>
In-Reply-To: <20640@nixpkgs.nixlore.dev>
References: <20640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20640#issuecomment-262428670
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grsec kernel on 16.09 is based on 4.8. What you're seeing is a result of the channel lagging for a bit.

Please do not set `boot.kernelPackages`, unless you're specifying a custom grsec enabled kernel package set. In your config snippet, you've effectively overriden grsec entirely.

Also, note that I don't always push updates immediately to stable because it sometimes breaks boot (happened twice with 4.8, which delayed the update more than usual). All in all, maintaining an unstable patchset on a stable branch is awkward ...
