From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.vinagre: fix build
Date: Sat, 21 Jul 2018 09:19:40 +0000
Message-ID: <41449.c406783144@nixpkgs.nixlore.dev>
In-Reply-To: <41449@nixpkgs.nixlore.dev>
References: <41449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41449#issuecomment-406783144
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same fix was necessary for dxx-rebirth: https://github.com/NixOS/nixpkgs/commit/effbf001b9913f9f12393f290b780296da4c66e0

Error was
```
similar/main/newdemo.cpp:3880:67: error: format not a string literal, format string not checked [-Werror=format-nonliteral]
    auto a = strftime(&filename[i], sizeof(filename) - i, sbuf, ptm);
```

But `hardeningDisable = [ "format" ]` didn't work, `NIX_CFLAGS_COMPILE = "-Wno-format-nonliteral";` did however. Not sure why.
