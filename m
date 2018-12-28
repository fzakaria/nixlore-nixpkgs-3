From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Switch default linux package to the new LTS, 4.19
Date: Fri, 28 Dec 2018 21:24:02 +0000
Message-ID: <52863.c450429719@nixpkgs.nixlore.dev>
In-Reply-To: <52863@nixpkgs.nixlore.dev>
References: <52863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52863#issuecomment-450429719
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I overlooked something when I initially said "includes the commit you bisected to". I was looking at *another* commit which I new should work. I was wrong, it does **not** include `4.14 -> 4.19` in its changes. only 889ef35303ff8223708ac74e58cc02dbbecaf964, which is the fix.

So, in order,

 * #52863 linuxPackages was upgraded to 4.19. (I missed how tests were failing.)
 * #52942 the workaround was added.

Bisecting will always fail in the range between those. b861ebb4c634cd474a1c688b61ab16c9c7eb7257..de86af48faa03a824917ac90f4776481c7ce9e54
