From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtbase: force to use bash in glibc system() and popen() calls
Date: Thu, 15 Mar 2018 12:48:51 +0000
Message-ID: <37082.c373364475@nixpkgs.nixlore.dev>
In-Reply-To: <37082@nixpkgs.nixlore.dev>
References: <37082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37082#issuecomment-373364475
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>And, FWIW, while the impurity here is in glibc this is also a qmake bug, as usages of `system` should not expect anything more than POSIX shell. So patches here would be reasonable to submit upstream.

For the record: the current version of the Single Unix Specification requires `command -v` to be available, see http://pubs.opengroup.org/onlinepubs/9699919799/utilities/command.html — so relying on it is in line with «/bin/sh is just POSIX»
