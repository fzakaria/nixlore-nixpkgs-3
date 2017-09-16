From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Sat, 16 Sep 2017 21:27:35 +0000
Message-ID: <28621.c329995908@nixpkgs.nixlore.dev>
In-Reply-To: <28621@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#issuecomment-329995908
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I needed just 1 line in /etc/fuse.conf, which is not ideal, but probably clean enough for now. I'm still not sure why the setuid wrapper isn't working, since needing `user_allow_other` is evidence that fusermount is not running as root.

@mguentner can you try https://github.com/NixOS/nixpkgs/pull/29133 and the tests you wrote for it?
