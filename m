From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Wed, 01 Jan 2020 18:35:06 +0000
Message-ID: <76420.c570073829@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-570073829
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have a pushed a potential fix, can you try it ?
> 
> It seems to work with the command line now, thanks!
> 
> On an interesting side note, the `aapt2` binary in the v27 api sdk directory (the one from the error message in my previous comment) did still not work. I then updated the sdk version to v28 everywhere, and this worked.
> 
> Now I just need to figure out a way to get this working within android studio...

What's your issue with Android Studio ?

To make it work, I go to Settings > Flutter
I then select flutter path by reading file `${which flutter}` and I put it in Android Studio.

Example:
```sh
$ which flutter-beta
/run/current-system/sw/bin/flutter-beta

$ cat /run/current-system/sw/bin/flutter-beta
#!/nix/store/xb062l4b76zyhq6grqf4iyfdikkpg8fl-bash-4.4-p23/bin/bash
export PUB_CACHE=${PUB_CACHE:-"$HOME/.pub-cache"}
/nix/store/9xyasfp1841bzkkaasp4vndjigijm13r-flutter-beta-1.12.13+hotfix.6-fhs-env/bin/flutter-beta-1.12.13+hotfix.6-fhs-env /nix/store/7vnqzs94ghismhfd19vv9gg3kgwx58fp-flutter-beta-1.12.13+hotfix.6-unwrapped/bin/flutter --no-version-check "$@"

# You need to copy path /nix/store/7vnqzs94ghismhfd19vv9gg3kgwx58fp-flutter-beta-1.12.13+hotfix.6-unwrapped in this case.
```

I don't know if I can fix it with this package but if I find a simpler way to do it, I will share it here.
