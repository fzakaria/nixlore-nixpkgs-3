From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quite a few packages have unnecessarily large runtime closures due to persisted build config
Date: Thu, 22 Jan 2015 07:23:52 +0000
Message-ID: <5895.c70981074@nixpkgs.nixlore.dev>
In-Reply-To: <5895@nixpkgs.nixlore.dev>
References: <5895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5895#issuecomment-70981074
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perl in particular tries to collect lots of information (and store it in the output), e.g. system admin's e-mail address, etc. I still wasn't able to make it completely pure on Linux, but there it depends "just" on gcc, coreutils, and glibc (as of master).

For necessary build dependencies, I see no better way than changing the config files after installation.
