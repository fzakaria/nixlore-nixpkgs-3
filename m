From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Tue, 22 Aug 2017 18:37:09 +0000
Message-ID: <9250.c324114724@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-324114724
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying out an approach leveraging [rcm](https://github.com/thoughtbot/rcm).  I write a custom "dotFiles" package in my `~/.nixpkgs`.  The source includes both static files and nix code that produces dynamic ones, all of which end up in `$out` at the end.  Then I write an `install.nix` with no build steps, but a shellHook `${rcm}/bin/rcup -v -d ${dotFiles}; exit`, so it can be run with nix-shell.

I started doing this because I got sick of writing wrappers like the above, and even started running into programs that did not have a flag to override where they look for configuration.
