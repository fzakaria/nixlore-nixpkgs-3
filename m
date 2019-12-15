From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Sun, 15 Dec 2019 21:08:40 +0000
Message-ID: <75561.c565847002@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-565847002
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm glad you worked this out @kwohlfahrt! as for the other command line interface executables, could you perhaps just verify, as a start, that the command line tools [listed here](https://www.intel.com/content/dam/www/programmable/us/en/pdfs/literature/manual/tclscriptrefmnl.pdf) are runnable from inside the FHS env? You can test it by temporarily replacing the `runScript` with `bash` and then see if you can launch them from that shell..

If they all work fine, I think we can work out together a way to make all of these executables available in the user's `$PATH` with a wrapper package and a wrapper script, as I tried to explain in my [previous comment](https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-565758484).
