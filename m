From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem starting chromium
Date: Wed, 30 Oct 2019 14:58:24 +0000
Message-ID: <67234.c547948346@nixpkgs.nixlore.dev>
In-Reply-To: <67234@nixpkgs.nixlore.dev>
References: <67234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67234#issuecomment-547948346
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I figured this out, I'll write a patch later on if nobody else does it first.

For context, the wrapper script is given below.

The relevant part is the `export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:"` which ends up setting up the path as just a colon `:`. You might think that this is a safe default, but this is actually a corner case on how the paths are resolved. According to [this](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=775704) a path ending with a colon means that the current working directory is added to the path.

In my case, I have a `libpcre.so.1` in my home directory (for whatever reason), which was selected over the system libraries since by default the CWD is HOME.

The fix would be to not do `export LD_LIBRARY_PATH="\$LD_LIBRARY_PATH:${libPath}"`, but have the colon conditional based on whether the `${libPath}` is empty

``` sh
#! /nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash -e

if [ -x "/run/wrappers/bin/__chromium-suid-sandbox" ]
then
  export CHROME_DEVEL_SANDBOX="/run/wrappers/bin/__chromium-suid-sandbox"
else
  export CHROME_DEVEL_SANDBOX="/nix/store/yrdbib5yhm7m5bpca75g2l97143bskla-chromium-78.0.3904.70-sandbox/bin/__chromium-suid-sandbox"
fi

export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:"

# libredirect causes chromium to deadlock on startup
export LD_PRELOAD="$(echo -n "$LD_PRELOAD" | tr ':' '\n' | grep -v /lib/libredirect\\.so$ | tr '\n' ':')"

export XDG_DATA_DIRS=/nix/store/m6q8c22xfldzfsr8xizzgbfjh9wm70bk-cups-2.2.12/share:/nix/store/gy3pcnn4j7iqhhmk2fyafk5krl3psn9i-gtk+3-3.24.10/share:/nix/store/4xyyscml9mg2jifqal1z7q7nngkwrdaw-adwaita-icon-theme-3.32.0/share:/nix/store/6ggm104z9dnx0m0lbqcqmdqswh2gn01a-hicolor-icon-theme-0.17/share:/nix/store/m6q8c22xfldzfsr8xizzgbfjh9wm70bk-cups-2.2.12/share:/nix/store/gy3pcnn4j7iqhhmk2fyafk5krl3psn9i-gtk+3-3.24.10/share:/nix/store/4xyyscml9mg2jifqal1z7q7nngkwrdaw-adwaita-icon-theme-3.32.0/share:/nix/store/6ggm104z9dnx0m0lbqcqmdqswh2gn01a-hicolor-icon-theme-0.17/share:/nix/store/sggza6377wfflqgzflhrfchgay6a5clf-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0:/nix/store/gy3pcnn4j7iqhhmk2fyafk5krl3psn9i-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10:/nix/store/sggza6377wfflqgzflhrfchgay6a5clf-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0:/nix/store/gy3pcnn4j7iqhhmk2fyafk5krl3psn9i-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS

exec "/nix/store/gam17vhrh1nbf02bpa29b65c3h1f1m4m-chromium-unwrapped-78.0.3904.70/libexec/chromium/chromium"   "${extraFlagsArray[@]}" "$@"
```
