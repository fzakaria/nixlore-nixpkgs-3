From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Mon, 11 Mar 2019 08:52:44 +0000
Message-ID: <56922.c471453485@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-471453485
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed the systemd unit config, comparing it to upstream unit.  Minor changes:
- `NoNewPrivileges = true;  PrivateDevices = true;` these seem OK
- `RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";`
I'm perhaps missing the point there.  And according to docs it's not much use without `SystemCallArchitectures=native`, because of the former _not_ restricting 32-bit x86 syscalls.
- `StartLimitInterval = "0";`  Can you explain why?  Are restart bursts required for something?  BTW, the option [has been renamed](https://github.com/systemd/systemd/commit/f0367da7d1a61).

[resolved below] Now, the change I consider big: `DynamicUser = "yes";`.  Well, I can't claim to have much experience using this option or running authoritative DNS, but it seems quite a non-standard setup at least.  Can you explain why not use a standard "persistent" user instead?  I couldn't quickly find in docs in what way the state directory is being kept between service restarts, etc.
