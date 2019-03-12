From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Tue, 12 Mar 2019 14:11:58 +0000
Message-ID: <56922.c472017231@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-472017231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reviews. I made the following changes:

-  Added `SystemCallArchitectures=native` to prevent circumvention of `RestrictAddressFamilies` via syscalls against non-native ABIs
- Dropped `StartLimitInterval`, it was a leftover from copying and pasting an example systemd unit description
- Restricted `StateDirectoryMode` from `0755` to `0700`

I'm looking into tests right now. Also I'm still wondering what (the package, the module, something else?) is responsible for getting man pages into the system environment.
