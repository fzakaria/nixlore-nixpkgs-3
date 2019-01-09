From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwig-studio2: 2.3.5 -> 2.4.3
Date: Wed, 09 Jan 2019 10:05:58 +0000
Message-ID: <53451.c452641012@nixpkgs.nixlore.dev>
In-Reply-To: <53451@nixpkgs.nixlore.dev>
References: <53451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53451#issuecomment-452641012
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah I tested bitwig-studio1, save and open does not work anymore:
```
com.bitwig.base.io.ProcessException: Error executing command zenity --file-selection --title "Save Project" --save --confirm-overwrite --file-filter "Bitwig Project | *.bwproject | *.bwsong | *.fls" --filename "/home/palo/Bitwig Studio/Projects/": Cannot run program "zenity": error=2, No such file or directory
```

I guess zenity is missing.

I tested it using `nix-review pr 53451` and `./result/bitwig-studio1/bin/bitwig-studio`

I couldn't test it for `bitwig-studio2` because I don't have a license and the demo version has open and save disabled.
