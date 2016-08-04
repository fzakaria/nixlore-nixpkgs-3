From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gma500_gfx
Date: Thu, 04 Aug 2016 21:54:05 +0000
Message-ID: <14727.c237695360@nixpkgs.nixlore.dev>
In-Reply-To: <14727@nixpkgs.nixlore.dev>
References: <14727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14727#issuecomment-237695360
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, confirmed this is the issue. You have to enable these in your kernel configuration:
- `DRM_GMA600 y`
- `DRM_GMA3600 y`

… e.g. in `/etc/nixos/configuration.nix`:

``` nix
{
  nixpkgs.config.packageOverrides = super: {
    stdenv = super.stdenv // {
      platform = super.stdenv.platform // {
        kernelExtraConfig = ''
          DRM_GMA600 y
          DRM_GMA3600 y
        '';
      };
    };
  };
}
```

@edolstra, @shlevy, @joachifm, I’d like to propose adding those to options to the mainline kernels. These VGA controllers are usually put into slow netbooks. It took me 12 hours today to recompile the kernel on my mom’s netbook, for her to have working graphics. Both Debian and Arch have these options enabled, I’ve not checked other distros. @joachifm says this “sounds like an uncontroversial feature request.” What do you think?
