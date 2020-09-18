From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 18 Sep 2020 16:57:18 +0000
Message-ID: <9656.c694977158@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-694977158
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming you've either set the security wrapper yourself or let the module do it for you:
```
  programs.xss-lock = {
    enable = true;
    lockerCommand = "/run/wrappers/bin/slock";
  };
```
This works because the suid version is accessible at that path.
The `"${pkgs.slock}/bin/slock"` path is the non-suid wrapped binary, and therefore won't work.

Incidentally if anyone knows how to get the suid wrapped path without hard-coding it I'd love to know.
