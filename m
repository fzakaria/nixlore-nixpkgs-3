From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libspnav: init at 0.2.3
Date: Tue, 19 Jan 2016 14:50:55 +0000
Message-ID: <12402.c172875984@nixpkgs.nixlore.dev>
In-Reply-To: <12402@nixpkgs.nixlore.dev>
References: <12402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12402#issuecomment-172875984
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's what it was first but now I can't see any advantage anymore. So are there any reasons why you want to maintain a separate derivation?

Well, it's not intuitive to have to add a library to the system path to get the executable to test the device. If another program, like `freecad` or `spacenavd` depends on `libspnav` and the user adds this to this nixos configuration, the executable `spnav-cube-example` won't be in the path and thus won't be available to the user. It will, however, be part of the `libspnav` derivation and present in the nix store.

You could split those two up but refer to the same `src` and `version`. You can for example look at 03959d46165f49e6c3629cf1bf2a9ce0f6933de3 where I did this for `whois` because it's part of the source tarball of `mkpasswd`.

Another option would be to use another output for `spnav-cube-example` or the lib itself. For instance, look at `xfsprogs`.
