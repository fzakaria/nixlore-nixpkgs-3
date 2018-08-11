From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Sat, 11 Aug 2018 16:00:32 +0000
Message-ID: <44896.rc209430471@nixpkgs.nixlore.dev>
In-Reply-To: <44896.rc209429389@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev> <44896.rc209429389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#discussion_r209430471
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18864,6 +18863,12 @@ with pkgs;
>      headless = true;
>    });
>  
> +  virtualboxExtpack = callPackage ../applications/virtualization/virtualbox/extpack.nix { };
> +
> +  virtualboxWithExtpack = lowPrio (virtualbox.override {

@flokli Thanks for reviewing this!

To be honest, I'm actually not sure what role `lowPrio` is playing.

You can't tell because Github cuts off the `all-packages.nix` file, but there are actually a couple different versions of the virtualbox derivation:

```nix
  virtualbox = callPackage ../applications/virtualization/virtualbox {
    stdenv = stdenv_32bit;
    inherit (gnome2) libIDL;
    pulseSupport = config.pulseaudio or true;
  };

  virtualboxHardened = lowPrio (virtualbox.override {
    enableHardening = true;
  });

  virtualboxHeadless = lowPrio (virtualbox.override {
    enableHardening = true;
    headless = true;
  });
```

I setup `virtualboxWithExtpack` to use `lowPrio` because that's what `virtualboxHardened` and `virtualboxHeadless` derivations were doing.

I'm not sure if it is "correct" to use `lowPrio` here or not.

If you think that `lowPrio` shouldn't be used here, definitely let me know!
