From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's not clear how to enable core dumps
Date: Wed, 24 Apr 2019 12:31:13 +0000
Message-ID: <60088.c486207860@nixpkgs.nixlore.dev>
In-Reply-To: <60088@nixpkgs.nixlore.dev>
References: <60088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60088#issuecomment-486207860
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was just no crash. I tested with `kill -SIGSEGV 12420` and got a core dump.

Also can confirm that `  systemd.coredump.enable = true;` is actually enough.

The description was added by @auntieNeo in https://github.com/NixOS/nixpkgs/commit/847f8297fc9f2bf692147008b731657182d3a3f2 4 years ago. Do you remember what was the problem then and test if it is fixed now? Maybe we can just remove the hint.
