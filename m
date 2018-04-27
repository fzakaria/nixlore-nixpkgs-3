From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect still broken in virt-viewer
Date: Fri, 27 Apr 2018 10:12:37 +0000
Message-ID: <39596.c384928267@nixpkgs.nixlore.dev>
In-Reply-To: <39596@nixpkgs.nixlore.dev>
References: <39596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39596#issuecomment-384928267
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji spice_gtk is part of my environment.systemPackages. So this should not be the issue.

In nixos dependency management should be handled by the packages not by the user.
If your "fix" requires the user to manually add another package, then please make this version an optional override  and make the one without policy kit default - as it was before.
Manually managing if a user should have access rights to USB is ok for me, but manually managing dependencies is not.

I got it working by disabling polkit. The version with polkit does not work by its own.

```nix
nixpkgs.config.packageOverrides = pkgs: with pkgs; {
      spice-gtk = spice-gtk.override {
        withPolkit = false;
      };
    };
```
