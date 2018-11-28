From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql parallel builds fail on Darwin
Date: Wed, 28 Nov 2018 00:53:13 +0000
Message-ID: <51093.c442276564@nixpkgs.nixlore.dev>
In-Reply-To: <51093@nixpkgs.nixlore.dev>
References: <51093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51093#issuecomment-442276564
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found https://seclists.org/nmap-dev/2009/q1/166 which seems to discuss a similar problem with races in ranlib invocations on ~~OSX~~ macOS.

I note that the build log calls `ar crs libpgtypes.a ...` multiple times. Is it possible that they are stepping over each other?
