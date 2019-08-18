From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated fix for Perl programs on Darwin
Date: Sun, 18 Aug 2019 05:04:19 +0000
Message-ID: <66446.c522291544@nixpkgs.nixlore.dev>
In-Reply-To: <66446@nixpkgs.nixlore.dev>
References: <66446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66446#issuecomment-522291544
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rewrote this PR to introduce a shell function called `shortenPerlShebang`. This function is invoked in the `postInstall` phase for ack, biber, exiftool, and youtube-viewer when building for Darwin. If this approach looks good then I will

- mention this function in the manual,
- add some inline documentation of the function,
- add a check to ensure that the file being operated on actually does have a Perl shebang line, and
- print a warning message if the resulting shebang line is still longer than 512 characters.
