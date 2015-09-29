From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: http-parser doesn't build with sandbox enabled
Date: Tue, 29 Sep 2015 20:12:12 +0000
Message-ID: <10091.c144178176@nixpkgs.nixlore.dev>
In-Reply-To: <10091@nixpkgs.nixlore.dev>
References: <10091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10091#issuecomment-144178176
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are two levels of solution here:
1. Compile `sysctl` ourselves: http://www.opensource.apple.com/source/system_cmds/system_cmds-643.30.1/sysctl.tproj/
2. Realize that most things that want `sysctl` are doing the sort of thing that we don't want them to do. In this case, it looks like `gyp` is trying to figure out how many CPUs we have so that presumably it can build things in parallel. We have a Nix variable for that, and `gyp` should be fixed to respect our variable.

Obviously, I'd prefer #2 :smile:
