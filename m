From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add openssh as a runtime dependency
Date: Thu, 31 Mar 2016 17:33:45 +0000
Message-ID: <14207.c204042209@nixpkgs.nixlore.dev>
In-Reply-To: <14207@nixpkgs.nixlore.dev>
References: <14207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14207#issuecomment-204042209
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra can't we say "given that every linux user is likely to have `glibc` installed, there's no need to add it to any closure"? It feels weird to see you advocating that position. I realize that libraries are a little different from executables, but you could say the same thing about `coreutils`, or `findutils`, or all sorts of crap that most distros consider "basic prerequisites". What I like about Nix is that every program does actually specify what it needs, rather than relying on implicit assumptions of what's likely to exist at runtime.

Is there a better way to think about this? When is it okay to say "every X is likely to already have Y so let's not bother adding it to the closure"?
