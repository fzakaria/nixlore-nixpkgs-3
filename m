From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: http-parser doesn't build with sandbox enabled
Date: Tue, 29 Sep 2015 20:48:23 +0000
Message-ID: <10091.c144187167@nixpkgs.nixlore.dev>
In-Reply-To: <10091@nixpkgs.nixlore.dev>
References: <10091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10091#issuecomment-144187167
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin ipc-posix-sem is part of the POSIX IPC spec. I think it's probably okay to let packages do IPC (polyml does), and as you can see, it's not gyp doing the IPC stuff anyway. It looks like the multiprocessing library is, which doesn't surprise me.

Regardless, gyp is a giant ball of crap that we maybe need to write a whole stdenv preHook to handle.
