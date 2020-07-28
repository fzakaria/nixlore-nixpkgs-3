From: "Camsbury" <Camsbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Tue, 28 Jul 2020 15:42:56 +0000
Message-ID: <9656.c665116519@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-665116519
X-GitHub-Login: Camsbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to get this working for the `xss-lock` config?
```  security.wrappers.slock.source = "${pkgs.slock.out}/bin/slock";
  programs.xss-lock = {
    enable = true;
    lockerCommand = "${pkgs.slock.out}/bin/slock"; # also tried pkgs.slock
  };
```

I have `  security.wrappers.slock.source = "${pkgs.slock.out}/bin/slock";`, but still no luck.
