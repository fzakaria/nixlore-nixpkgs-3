From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: hp-setup and hp-plugin broken
Date: Sun, 03 Jan 2021 19:28:12 +0000
Message-ID: <21796.c753665131@nixpkgs.nixlore.dev>
In-Reply-To: <21796@nixpkgs.nixlore.dev>
References: <21796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21796#issuecomment-753665131
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to report that I tried out the instructions at https://nixos.wiki/wiki/Printing and was able to successfully print a CUPS test page out of my HP printer. Commit is https://github.com/listx/syscfg/commit/bb5ec9591804f5bf07187bbfece738c906b54fe4.

When I originally filed this issue I was just trying to get my HP printer to print *anything*. Now that I can print from CUPS a test page as well as just print in general from other applications, I'm satisfied.

According to https://developers.hp.com/hp-linux-imaging-and-printing/install/manual/hp_setup the whole point of `hp-setup` is to just add the printer to the system so that other apps can use it to print. As this has already been achieved through the CUPS web UI, I think this issue can be closed. FWIW the stacktrace that was posted in https://github.com/NixOS/nixpkgs/issues/21796#issuecomment-661797497 was also observed on my end when I ran `nix run nixpkgs.hplipWithPlugin -c sudo hp-setup` but that probably requires patching the upstream Python sources.
