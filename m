From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging]freeglut: 3.0.0 -> 3.2.1
Date: Thu, 19 Dec 2019 15:28:57 +0000
Message-ID: <70235.c567536852@nixpkgs.nixlore.dev>
In-Reply-To: <70235@nixpkgs.nixlore.dev>
References: <70235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70235#issuecomment-567536852
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The freeglut-3.2.1 setup does not produce a lib/pkgconfig/freeglut.pc file, only a glut.pc.  However,
packages like Haskell's GLUT seem to require it.  Should there be a:

 postFixup = ''
    ln -s glut.pc $dev/lib/pkgconfig/freeglut.pc
  '';
