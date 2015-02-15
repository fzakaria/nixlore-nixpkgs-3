From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 19:11:34 +0000
Message-ID: <6342.c74431626@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74431626
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now, I have something that works inside the nix-shell using `wrapProgram` and `propagatedBuildInputs`:

``` sh
# tony at dagobah in ~/repo/perso/nixpkgs on git:add-microscheme o [20:06:54]
$ nix-shell -A microscheme

\[\][nix-shell:~/repo/perso/nixpkgs]$\[\] sudo ./result/bin/microscheme -m UNO -d /dev/ttyACM0 -auc ~/repo/perso/microscheme/examples/BLINK.ms
[sudo] password for tony:
Microscheme 0.8, (C) Ryan Suchocki
>> Treeshaker: After 4 rounds: 84 globals purged! 22 bytes will be reserved.
>> 18 lines compiled OK
>> Assembling...
>> Uploading...

avrdude: AVR device initialized and ready to accept instructions

Reading | ################################################## | 100% 0.01s

avrdude: Device signature = 0x1e950f
avrdude: reading input file "/home/tony/repo/perso/microscheme/examples/BLINK.hex"
avrdude: writing flash (2080 bytes):

Writing | ################################################## | 100% 0.35s

avrdude: 2080 bytes of flash written

avrdude: safemode: Fuses OK (E:00, H:00, L:00)

avrdude done.  Thank you.

>> Cleaning Up...
>> Finished.

```

But somehow if I install it:

``` sh
nix-env -f . -i microscheme
```

It does not work.
(Reloading a new session terminal env and executing again also fails.)

The only thing I see about runtime dependencies on the manual is `propagatedBuildInputs`.

Quoting the [manual](http://nixos.org/nixpkgs/manual/):

``` txt
propagatedBuildInputs

    Like buildInputs, but these dependencies are propagated:
    that is, the dependencies listed here are added to the buildInputs
    of any package that uses this package as a dependency. So if package
    Y has propagatedBuildInputs = [X], and package Z has buildInputs = [Y],
    then package X will appear in Z’s build environment automatically.
```

This does not help me regarded what I want. But, this helps:

``` txt
3. In the fixup phase, it writes the propagated build inputs
(propagatedBuildInputs) to the file $out/nix-support/propagated-user-env-packages.
nix-env recursively installs all packages listed in this file when you install
a package that has it. This ensures that a Perl package can find its dependencies.
```

_Note_ 
The file do exists locally after building the derivation (containing what I want avrdude and avr-gcc-libc). But somehow, this is not installed with nix-env (the way I asked anyway).

``` sh
# tony at dagobah in ~/repo/perso/nixpkgs on git:add-microscheme o [19:55:40]
$ ll result
lrwxrwxrwx 1 tony users 66 Feb 15 19:26 result -> /nix/store/p7xk7n7cri1sj2wk40027a4gdzxc2w5j-microscheme-2015-02-04

# tony at dagobah in ~/repo/perso/nixpkgs on git:add-microscheme o [20:00:18]
$ ll result/
total 12K
dr-xr-xr-x 2 root nixbld 4.0K Jan  1  1970 bin
dr-xr-xr-x 2 root nixbld 4.0K Jan  1  1970 examples
dr-xr-xr-x 2 root nixbld 4.0K Jan  1  1970 nix-support

# tony at dagobah in ~/repo/perso/nixpkgs on git:add-microscheme o [20:00:20]
$ cat result/nix-support/propagated-native-build-inputs
/nix/store/khd56lwgqk5n1jm9y2gysabcp5n6qnb7-avrdude-6.1 /nix/store/xjxvfdx5awyjhv0zzah35h401f094fbv-avr-gcc-libc
```

So, do you see anything wrong in the [latest derivation](https://github.com/NixOS/nixpkgs/commit/6471617a96d8bec76e44ddb1fbe3d86d77937bb5)?

Thanks.

Cheers,
