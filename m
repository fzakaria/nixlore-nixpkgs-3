From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Mon, 08 Aug 2016 09:49:09 +0000
Message-ID: <3702.c238190575@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-238190575
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai, what do you mean by immutable? In your `configuration.nix`, after adding my `loginctl-linger.nix` to `imports = []`, you can do:

``` nix
{
  imports = [
    (pkgs.fetchurl { src = "https://raw.githubusercontent.com/michalrus/dotfiles/ebd5fa9583f82589f23531647aa677feb3f8d344/.nixos-config.symlink/modules/loginctl-linger.nix"; sha256 = "…"; })
  ];
  users.extraUsers.cmcdragonkai = {
    description = "Roger Qiu";
    isNormalUser = true;
    linger = true;
  };
}
```

And this is quite immutable. :smiley: 

Or do you mean immutable wrt. manually running `sudo loginctl enable-linger cmcdragonkai`? =P That would require patching `loginctl`. **BUT**. If you mess up manually, and rerun `sudo nixos-rebuild switch`, all will be fixed.

N.b., I’ve opened a feature quest in systemd for the functionality of listing users with lingering enabled → https://github.com/systemd/systemd/issues/3907.
