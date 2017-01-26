From: "goffrie" <goffrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes on first run
Date: Thu, 26 Jan 2017 18:25:54 +0000
Message-ID: <21148.c275469074@nixpkgs.nixlore.dev>
In-Reply-To: <21148@nixpkgs.nixlore.dev>
References: <21148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21148#issuecomment-275469074
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel The mmap is `MAP_ANONYMOUS` so there's no FS involved. I suspect it's a problem with mapping `PROT_WRITE|PROT_EXEC`, a pax thing?
