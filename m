From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sat, 24 Nov 2018 18:36:05 +0000
Message-ID: <41340.c441387183@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-441387183
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout What is the maximum command line length on the version of OSX you're using?

I cannot reliably find information about this on the Internet, but https://apple.stackexchange.com/questions/254010/is-there-a-way-around-error-command-line-too-long suggests it's 130592 and your command line in question is 137k long.

@matthewbauer's fix is about environment variables, which unfortunately don't appear in your output, so we can't exactly tell. Perhaps with some equivalent of `strace` on OSX it could be shown what the actual environment variables are during the `exec()` call, so we can be sure that it's really the command line arguments limit, not long environment variables?

In any case, the command line looks reasonable to me, I don't think it can be shortened.

I think we really have to fix this issue in upstream compilers (like I said in https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-399465674 for gcc, I didn't know clang has a similar issue), as we can only get so far with hacky workarounds trying to reduce the command line length. Modern programs link many libraries, and compilers must support that, there is no way around it.
