From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: dracut: init at 049
Date: Sun, 22 Mar 2020 14:04:02 +0000
Message-ID: <77868.rc396097337@nixpkgs.nixlore.dev>
In-Reply-To: <77868.patch.d617657371f2@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev> <77868.patch.d617657371f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868#discussion_r396097337
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  '';
> +  postPatch = ''
> +    substituteInPlace dracut.sh \
> +      --replace 'dracutbasedir=/usr/lib/dracut' "dracutbasedir=$out/lib/dracut"
> +    substituteInPlace lsinitrd.sh \
> +      --replace 'dracutbasedir=/usr/lib/dracut' "dracutbasedir=$out/lib/dracut"
> +  '';
> +  postFixup = ''

> Any alternative to setting the PATH for all the scripts?

I think @CMCDragonkai you can do something like this (not tested):

```suggestion
  # put here all the packages you need - wrap them all
  wrapPATH = lib.makeBinPath [ ... ];
  postFixup = ''
    wrapProgram $out/bin/dracut --set PATH ${wrapPATH}
  '';
```

BUT, TBH I'm a bit conflicted whether **all** of those packages are needed as they are expected to be available in almost every environment. Personally, I'd drop at least:

- `gzip`
- `bzip2`
- `xz`
- `gnugrep`
- `gnused`

BTW I assume `makeBinPath` uses the order of the packages it gets in order to give precedence in `$PATH`. Hence,  If upstream requires explicitly `gnused` instead whatever's in `coreutils`, you should put `gnused` before `coreutils`.
