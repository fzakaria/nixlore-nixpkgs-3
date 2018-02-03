From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zfs: refactor - adding new option for support of new native encryption format
Date: Sat, 03 Feb 2018 18:28:31 +0000
Message-ID: <34559.c362842731@nixpkgs.nixlore.dev>
In-Reply-To: <34559@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559#issuecomment-362842731
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis 

My thinking is that the format change requires quite some action... existing datasets can't be used anymore. E.g. someone has the nixos root installation in an encrypted dataset. At some point in the boot process it will stop booting (after entering password though). So if it gets added to unstable now and someone just upgrades they might now know where the problem is.

Hence I think some time should be given for those that do not want to make the format change just now.

E.g. in my situation I only have about 100 GB left on my disk but one dataset is 500GB in size... I need to send it first somewhere else, delete the existing one and reimport it... it just takes time and it could take a lot of time for bigger setups.
