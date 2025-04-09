From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Wed, 09 Apr 2025 10:38:47 +0000
Message-ID: <65000.c2789223612@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-2789223612
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium recently stopped working with scudo. Same situation with Firefox.
Firejail wrap is the only solution I found except disabling system-wide scudo altogether.
```
programs.firejail = {
  enable = true;
  wrappedBinaries = {
    chromium = {
      executable = "${pkgs.chromium}/bin/chromium-browser";
      profile = "${pkgs.firejail}/etc/firejail/chromium-browser.profile";
      extraArgs = [
        "--blacklist=/etc/ld-nix.so.preload"
      ];
    };
  };
};
```
