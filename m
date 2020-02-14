From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Fri, 14 Feb 2020 04:12:11 +0000
Message-ID: <79941.c586089172@nixpkgs.nixlore.dev>
In-Reply-To: <79941@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#issuecomment-586089172
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, `sys/proc.h` on my macOS 10.15 system has `#include <sys/time.h>` (`struct itimerval` is defined in that header) but `/nix/store/0xqs5h1n9avficlxbhh299bphpmnpbhk-Libsystem-osx-10.12.6/include/sys/proc.h` is missing that include. That missing include is the proximate cause for the error, so perhaps we can work around it by inserting an `#include <sys/time.h>` at the right spot, but I'll continue investigating.
