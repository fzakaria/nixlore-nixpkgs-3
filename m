From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: user not removed + home directory not created + NixOS confused
Date: Mon, 14 Nov 2016 08:54:02 +0000
Message-ID: <20406.c260280400@nixpkgs.nixlore.dev>
In-Reply-To: <20406@nixpkgs.nixlore.dev>
References: <20406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20406#issuecomment-260280400
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated above description to include the (apparently) relevant line

```
    extraGroups = ["wheel" "cdrom" "networkmanager" "scanner" "vboxusers"];
```

in each user configuration.

Line where the error occurs (last commit on Aug 30, I assume I have the same version on my system):
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl#L144

Uses perl `rename` function, which has portability problems according to http://perldoc.perl.org/functions/rename.html

`userdel` or `usermod` now fail with `cannot open /etc/passwd`, but file is present and (from a quick look) seems to be ok.
