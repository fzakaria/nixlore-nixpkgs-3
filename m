From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable AMD's amdkfd kernel driver in >= 4.20
Date: Tue, 02 Apr 2019 20:51:25 +0000
Message-ID: <57885.c479196200@nixpkgs.nixlore.dev>
In-Reply-To: <57885@nixpkgs.nixlore.dev>
References: <57885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57885#issuecomment-479196200
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saying, the thing I looked at was "why doesn't it work starting with 4.20"; which was because of how it now it apparently is integrated more deeply in the AMD parts, so it has to either be enabled or disabled, it cannot be compiled as a module as before. (The compilation as a module made it automatically available due to the rule of building anything that can be built as a module by default.)

 * * *

As to whether to get this in or not? I'm not sure what it might mean. It is an option after all. Are there risks to break the GPU drivers for some AMD hardware? Is it benign and simply behind an option flag?

Looks like it should be fine Among others, [ubuntu has turned it on](https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1804706). [ArchLinux, too turns it on by default](https://git.archlinux.org/svntogit/packages.git/commit/trunk?h=packages/linux&id=0a8cba33e3b8289624c6b9bf5aae6a9ce2c7cc16). I'm thinking Debian might too, but didn't find a proper bug report or commit (and don't really care at that point).

I'm not seeing any reason to hold this back.

Just checked (just in case) and both 4.19 and 4.20 built here on this PR
