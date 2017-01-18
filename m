From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Wed, 18 Jan 2017 03:38:47 +0000
Message-ID: <18015.c273374379@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-273374379
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also hitting this problem, now. @cleverca22's workaround, while humorous, isn't very realistic. A (very crappy) workaround is:

```
    environment.etc."Fixups".text = ''
      ${pkgs.glibc}
      ${pkgs.glibc.bin}
      ${pkgs.glibc.debug}
      ${pkgs.glibc.out}
      ${pkgs.glibc.dev}
      ${pkgs.glibc.static}
    '';

```

on the builders.
