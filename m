From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr/share in canon-cups-ufr2-2.90
Date: Fri, 20 Jan 2017 16:06:42 +0000
Message-ID: <21955.c274109594@nixpkgs.nixlore.dev>
In-Reply-To: <21955@nixpkgs.nixlore.dev>
References: <21955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21955#issuecomment-274109594
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I may have messed that up – but now I've got this, and same error:

```
    wrapProgram "$out/lib/cups/filter/pstoufr2cpca" \
      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
      --set NIX_REDIRECTS /usr/share/cnpkbidi=$out/share/cnpkbidi
```

The wrapped script file:

```bash
#! /nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash -e
export LD_PRELOAD="/nix/store/zvf7adb9kp0k5bpx75kim98hinsglizk-libredirect-0/lib/libredirect.so"
export NIX_REDIRECTS="/usr/share/cnpkbidi=/nix/store/wliqrasw2fyydzxsbyzs9mdm5krvbh43-canon-cups-ufr2-2.90/share/cnpkbidi"
exec -a "$0" /nix/store/wliqrasw2fyydzxsbyzs9mdm5krvbh43-canon-cups-ufr2-2.90/lib/cups/filter/.pstoufr2cpca-wrapped "${extraFlagsArray[@]}" "$@"
```

Does that seem right?

What's the difference between makeWrapper and wrapProgram?
