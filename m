From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql parallel builds fail on Darwin
Date: Wed, 28 Nov 2018 00:38:29 +0000
Message-ID: <51093.c442273693@nixpkgs.nixlore.dev>
In-Reply-To: <51093@nixpkgs.nixlore.dev>
References: <51093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51093#issuecomment-442273693
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais but that's the thing -- ar should be the command creating the archive. I don't see how this could be a make parallelism problem if the same command (at the Makefile level) which creates the .a also fails to read it for one of its steps. This seems like papering over an issue that's not properly understood.
