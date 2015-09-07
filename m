From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Mon, 07 Sep 2015 02:56:18 +0000
Message-ID: <9656.c138166123@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-138166123
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just the OOM killer; slock also needs root to read the password file: [1](http://git.suckless.org/slock/tree/slock.c#n89). Arch works because the Makefile installs slock as setuid: [2](http://git.suckless.org/slock/tree/Makefile#n48).

What's needed for NixOS to have logic like "if this program is installed in systemPackages then make a setuid wrapper for it", so that we don't have to chase down obscure messages in the program's source code...
