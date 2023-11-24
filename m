From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitk does not run
Date: Fri, 24 Nov 2023 00:32:22 +0000
Message-ID: <86003.c1825021479@nixpkgs.nixlore.dev>
In-Reply-To: <86003@nixpkgs.nixlore.dev>
References: <86003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86003#issuecomment-1825021479
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tracked this down a bit further.

This issue is entirely unrelated to gitk. Already pure Tk has this issue. You can reproduce as follows:

```
$ nix-shell -p tk
[nix-shell:~]$ echo "*font: xft:Bitstream Vera Sans Mono" | xrdb -merge
[nix-shell:~]$ wish
% button .a
expected integer but got "Vera"
```

If you configure a font name without spaces, the bug does not surface.
