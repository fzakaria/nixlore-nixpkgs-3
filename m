From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspell-dict-de-any-igerman98: init at 20160407
Date: Fri, 26 Aug 2016 08:54:00 +0000
Message-ID: <15507.c242671273@nixpkgs.nixlore.dev>
In-Reply-To: <15507@nixpkgs.nixlore.dev>
References: <15507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15507#issuecomment-242671273
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about the following solution: 
- Make a derivation called ispell-buildhash (this could actually be private because no package else require this)
- Build only buildhash by doing `make buildhash`
- skip all patches because they do not affect buildhash
