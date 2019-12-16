From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/bin/sh` & `/run/current-system/sw/bin/sh` is symlinked to a shell with bash-isms
Date: Mon, 16 Dec 2019 14:11:17 +0000
Message-ID: <74627.c566077289@nixpkgs.nixlore.dev>
In-Reply-To: <74627@nixpkgs.nixlore.dev>
References: <74627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74627#issuecomment-566077289
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>We occasionally get `/bin/sh` problems with some packages, which don't expect Bash being there. So far it wasn't very common issue, maybe that's why it is not pursued by maintainers.

All problems I have seen were caused by /bin/sh _not_ being Bash, and they were numerous enough that the decision was to not care and use Bash again.

>I haven't tried replacing /bin/sh with dash. Have you tried? Does system build/work fine?

Note that one can replace the normal /bin/sh and the build sandbox /bin/sh separately
