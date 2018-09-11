From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 20:13:18 +0000
Message-ID: <46534.c420409459@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-420409459
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone sent an article recently that might be useful:

https://worthdoingbadly.com/casesensitive-iossim/

Basically you can do ```taskpolicy -X``` to enable case sensitivity in macOS. taskpolicy is part of system_cmds but not currently built by us. We can probably fix that easily though.

EDIT: Just now realized it requires root privileges & a PID. Might be something worth doing in Nix though (which should know the PID).
