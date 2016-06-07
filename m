From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Tue, 07 Jun 2016 12:06:42 +0000
Message-ID: <16026.c224260523@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-224260523
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `fc-cache -rv` both as a normal user and as root, and rebooting the system, the default font settings are still not working.

`fc-cache -rv` tells something about an unwritable cache directory:

``` shell
# fc-cache -rv
/nix/store/ycpxf0i8df41cd20wbv9amkk1ijjq24a-dejavu-fonts-2.35: caching, new cache contents: 0 fonts, 1 dirs
[...]
Re-scanning /nix/store/bsl0fhisfb180a9v1zrgn3la4ja2m7gv-source-serif-pro-1.017/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/root/.cache/fontconfig: cleaning cache directory
/var/cache/fontconfig: cleaning cache directory
/nix/store/a8kmvl58x4xsa2flwrz17c4nd3g0khxd-fc-cache: not cleaning unwritable cache directory
fc-cache: succeeded
```

Maybe this can be relevant.
