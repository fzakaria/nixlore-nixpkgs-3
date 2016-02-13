From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use File::Spec to remove double backslashes from grub conf file
Date: Sat, 13 Feb 2016 12:24:46 +0000
Message-ID: <12956.c183657266@nixpkgs.nixlore.dev>
In-Reply-To: <12956@nixpkgs.nixlore.dev>
References: <12956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12956#issuecomment-183657266
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry, @benwbooth, but you are completely incorrect in your assertion regarding the nature of the problem---it was _exactly_ a consequence of no value being returned.

This was mentioned---albeit perhaps not as clearly as it might have been)---in #12949 ("it does spew a bunch of complaints about concatenating an undefined variable"), and it is quite easy for you to observe for yourself: rollback your `nixpkgs` to your prior commit, and run `nix-rebuild switch`.  What you will then see is:

```
    Use of uninitialized value $kernel in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 356.
    Use of uninitialized value $initrd in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 357.
    Use of uninitialized value $kernel in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 356.
    Use of uninitialized value $initrd in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 357.
    Use of uninitialized value $kernel in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 356.
    Use of uninitialized value $initrd in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 357.
    Use of uninitialized value $kernel in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 356.
    Use of uninitialized value $initrd in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 357.
    Use of uninitialized value $kernel in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 356.
    Use of uninitialized value $initrd in concatenation (.) or string at /nix/store/sg7grlwi2xsx3f1gx081gh0vcw6y43x3-install-grub.pl line 357.
```

repeated many, many times.  And the resulting `grub.cfg` has entries that look like:

```
    menuentry "NixOS - Default" {
    search --set=drive1 --fs-uuid bbf97785-583e-42f5-a03b-15b3e183191a
    search --set=drive2 --fs-uuid bbf97785-583e-42f5-a03b-15b3e183191a
      linux  systemConfig=/nix/store/5hqspna6lybajh2bb8an0hy4mnr2xvvb-nixos-system-aching-16.03.git.b861bf8 init=/nix/store/5hqspna6lybajh2bb8an0hy4mnr2xvvb-nixos-system-aching-16.03.git.b861bf8/init loglevel=4
      initrd 
    }
```

Which is missing paths to both the kernel and the initrd, which are the two things your changes were touching.

So I am, in fact, quite certain that the problem with your prior change was that you ended up returning no data, and thus I am skeptical of any change to this code that doesn't take the absolute minimum precaution of making sure that _some_ value is returned before it makes changes that can so easily render someone's system unbootable.
