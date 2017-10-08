From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnURL is being build with the wrong configure switches
Date: Sun, 08 Oct 2017 19:22:13 +0000
Message-ID: <30219.c335031275@nixpkgs.nixlore.dev>
In-Reply-To: <30219@nixpkgs.nixlore.dev>
References: <30219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30219#issuecomment-335031275
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra complexity is having one more expression in nixpkgs. Additionally I don't think we'd notice if it were broken in some subtle way, as long as gnunet kept working, so there's a risk of having a broken package waiting to surprise the first person who tries to use it with something other than gnunet.

Since @knedlsepp is claiming that we can achieve the same effect just by configuring libcurl differently, I'm tempted to just remove libgnurl. But I do not feel strongly about it, and also I am not currently using gnunet, so it's hard for me to test changes.
