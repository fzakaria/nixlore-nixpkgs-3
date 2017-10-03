From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beam.packages.erlangR20.elixir warning: latin1 encoding vs. utf8
Date: Tue, 03 Oct 2017 16:39:25 +0000
Message-ID: <30047.c333904674@nixpkgs.nixlore.dev>
In-Reply-To: <30047@nixpkgs.nixlore.dev>
References: <30047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30047#issuecomment-333904674
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that you have dropped the override. Is this because of these are just harmless warnings?

I've switched to the same nixpkgs and could not reproduce the warnings on Ubuntu:
```
$ git checkout 9824ca6975
HEAD is now at 9824ca6... caffe: Make 'bin' the first output

$ nix-build -A beam.packages.erlangR20.elixir .
[snip]
/nix/store/05ncr9vibjin9kshwws52ysyyhhz5dgw-elixir-1.5.1
```
Output is here:
https://pastebin.com/nL7GdDLv

I'll try to reproduce this on NixOS machine now.
