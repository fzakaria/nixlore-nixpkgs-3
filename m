From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabause: Qt4 -> Qt5, disable emu-compatibility.com in About menu
Date: Sun, 01 Oct 2017 15:14:38 +0000
Message-ID: <29899.c333383483@nixpkgs.nixlore.dev>
In-Reply-To: <29899@nixpkgs.nixlore.dev>
References: <29899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29899#issuecomment-333383483
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I beg to differ. Let's say you use "useSDL" as an example, so you end up with 

```nix
   buildInputs = [ some package and another ] 
  ++ lib.optionals useSDL [ one or more sdl packages ]
  ++ lib.optional (!useSDL) [ openal ];
```

That is far cleaner than having to remember which attributes to null for the various combinations.
