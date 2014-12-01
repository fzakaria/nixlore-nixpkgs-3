From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transient failure in nixos installer tests: swap.target unit fails to start
Date: Mon, 01 Dec 2014 22:46:05 +0000
Message-ID: <5193.c65148877@nixpkgs.nixlore.dev>
In-Reply-To: <5193@nixpkgs.nixlore.dev>
References: <5193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5193#issuecomment-65148877
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ordering can be achieved by writing systemd units instead of fstab entries. If we want to keep fstab entries, a possibility is to force the override of units when specifying systemd units in the nixos configuration. That way, fstab entry remains as is, and the systemd override only specifies orderings.
