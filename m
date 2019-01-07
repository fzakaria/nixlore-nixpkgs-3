From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: not working with hardened kernel 4.20
Date: Mon, 07 Jan 2019 10:26:40 +0000
Message-ID: <53522.c451889953@nixpkgs.nixlore.dev>
In-Reply-To: <53522@nixpkgs.nixlore.dev>
References: <53522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53522#issuecomment-451889953
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qolii there's a zfsUnstable package that seems to build with 4.20, I expect that's what is being used.

@Izorkin Alright, that indicates to me that the random seed used by randstruct is not carried over when building out-of-tree modules. I'll likely revert randstruct for now and create a tracking issue to get it working with out-of-tree modules.
