From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: backport parallel-make on macOS?
Date: Fri, 30 Nov 2018 20:53:08 +0000
Message-ID: <51251.c443336024@nixpkgs.nixlore.dev>
In-Reply-To: <51251@nixpkgs.nixlore.dev>
References: <51251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51251#issuecomment-443336024
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer This bug isn't about backporting the ranlib fix to 18.09, but about backporting a build-system fix the postgres devs have proposed (the target for the `.a` file that the build races over gets an extra `touch $@`, which supports subsecond timestamps).
