From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Strip with --strip-unneeded to reduce binary size.
Date: Mon, 08 Jul 2019 17:51:27 +0000
Message-ID: <64427.c509326726@nixpkgs.nixlore.dev>
In-Reply-To: <64427@nixpkgs.nixlore.dev>
References: <64427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64427#issuecomment-509326726
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this:
https://www.technovelty.org/linux/stripping-shared-libraries.html
https://www.debian.org/doc/debian-policy/ch-files.html#binaries

Apparently, `--strip-unneeded` is the right thing to do for both libraries and executables. I haven't managed to figure out what extra stuff gets stripped compared to `--strip-debug` though.

I'm going to change the default to `--strip-unneeded` and do a rebuild of my system to see if anything breaks and how it affects the closure size.
