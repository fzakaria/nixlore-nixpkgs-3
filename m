From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 17:54:12 +0000
Message-ID: <6342.c74428093@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74428093
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have tried and produced an environment to show the shortcomings described here.

Arduino plugged and ready:

``` sh
# tony at dagobah in ~/repo/perso/nixpkgs on git:add-microscheme x [18:47:26]
$ nix-shell -A microscheme
\[\][nix-shell:~/repo/perso/nixpkgs]$\[\] sudo ./result/bin/microscheme -m UNO -d /dev/ttyACM0 -auc ~/repo/perso/microscheme/examples/BLINK.ms
Microscheme 0.8, (C) Ryan Suchocki
>> Treeshaker: After 4 rounds: 84 globals purged! 22 bytes will be reserved.
>> 18 lines compiled OK
>> Assembling...
sh: avr-gcc: command not found
>> Warning: Command may have failed. (Exit code 32512)
sh: avr-objcopy: command not found
>> Warning: Command may have failed. (Exit code 32512)
>> Uploading...
sh: avrdude: command not found
>> Warning: Command may have failed. (Exit code 32512)
>> Cleaning Up...
>> Finished.
```

So now I have something to aim for!
(I did in thought but now it is in the realm of reality :)

_Note_
I had to clean up my env outside of nix-shell though... otherwise it worked...

``` sh
nix-env -e avr-gcc-glibc avrdude
nix-store --delete result
```

Cheers,
