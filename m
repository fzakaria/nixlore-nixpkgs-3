From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several packages have sbin folders
Date: Fri, 25 Dec 2015 22:38:36 +0000
Message-ID: <11939.c167265313@nixpkgs.nixlore.dev>
In-Reply-To: <11939@nixpkgs.nixlore.dev>
References: <11939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11939#issuecomment-167265313
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure they're not symlinks? E.g. for iptables `sbin` is a symlink: http://hydra.nixos.org/build/28549743/contents/1. The script seems to be working fine here and on Hydra.

For the other examples, they were written before the move-sbin-to-bin script, so they can probably just be fixed to use /bin.

A stricter policy would be to remove /sbin completely; I like that, as the current approach does cause some overhead, particularly in buildEnv (It's not smart enough to merge all the symlinks together)

Old mailing list discussion: http://comments.gmane.org/gmane.linux.distributions.nixos/14423
