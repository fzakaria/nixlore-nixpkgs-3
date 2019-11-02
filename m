From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Sat, 02 Nov 2019 16:26:56 +0000
Message-ID: <71052.c549059053@nixpkgs.nixlore.dev>
In-Reply-To: <71052@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#issuecomment-549059053
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for next review. Sorry it took so long. I needed to find some time while I'm on a machine that actually has mouse attached. Example configuration I've tested this with:

```nix
  services.xserver.imwheel = {
    enable = true;
    rules = {
      "chromium-browser" = ''
        None,      Up,   Button4, 8
        None,      Down, Button5, 8
        Shift_L,   Up,   Shift_L|Button4, 4
        Shift_L,   Down, Shift_L|Button5, 4
        Control_L, Up,   Control_L|Button4
        Control_L, Down, Control_L|Button5
      '';
    };
  };
```

I've also tested 2 mouses with multiple buttons to make sure default configuration doesn't break things like back and forward buttons.
