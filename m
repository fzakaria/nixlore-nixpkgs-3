From: "hsenag" <hsenag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox in bootstrap-tools doesn't work in WSL
Date: Fri, 26 May 2017 20:47:58 +0000
Message-ID: <24954.c304384771@nixpkgs.nixlore.dev>
In-Reply-To: <24954@nixpkgs.nixlore.dev>
References: <24954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24954#issuecomment-304384771
X-GitHub-Login: hsenag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the ``import i686.nix`` and replaced it with this:

       busybox = import <nix/fetchurl.nix> {
          # made by just building busybox in an existing x86_64 nix install
         url = http://urchin.earth.li/~ganesh/temp/busybox;
         sha256 = "1wdhy09h4csm7vjk05s5sc8a9wypbv94ln4ikzjvyayrminky5sg";
         executable = true;
      };

You're welcome to refer to my URL if you want (no promises about how long it'll stay) or you can do something similar.
