From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include the force_bind package
Date: Sun, 13 Nov 2016 12:47:33 +0000
Message-ID: <20306.c260184263@nixpkgs.nixlore.dev>
In-Reply-To: <20306@nixpkgs.nixlore.dev>
References: <20306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20306#issuecomment-260184263
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst  just $out/lib/force_bind.so looks meaningless. So or simple wrapper script need to be added (just export `LD_PRELOAD=$out/lib/force_bind.so && exec $@`), or it need to be packaged in conjuction with something, which will use it.
