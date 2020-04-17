From: "nschoe" <nschoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: copy config file in 'prePatch' instead of 'preBuild'
Date: Fri, 17 Apr 2020 13:09:18 +0000
Message-ID: <85055.c615234902@nixpkgs.nixlore.dev>
In-Reply-To: <85055@nixpkgs.nixlore.dev>
References: <85055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85055#issuecomment-615234902
X-GitHub-Login: nschoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace thanks for answering. Sorry I was not sure if I had to target `master` or the branch I was basing this on.

I guess i have to rebase first when targetting `master`, right? it's been a while since i used `rebase`, I'll have to look it up.

@Mic92 hum... I see what you mean, I'm not an expert on this. But if the patches don't change the same parts the user changed himself, it should be fine. Otherwise, I believe this to be a `git` conflict, and well... it requires manual intervention I guess.

I guess @andsild might be the one able to answer?

FWIW, I've used this in my `systemPackages` :

```nix
(st.override {
      # st is configured with a config.h file, use this one
      conf = builtins.readFile /home/nschoe/.config/st/config.h;

      patches = [
        # Allows scrolling the screen with Shift+Pg{Up,Down}
        (builtins.fetchurl { url = https://st.suckless.org/patches/scrollback/st-scrollback-0.8.2.diff ; })

        # Allows scrolling the screen with Shift+Mouse{Up,Down}
	(builtins.fetchurl { url = https://st.suckless.org/patches/scrollback/st-scrollback-mouse-0.8.2.diff ; })

	# Two patches to install solarized themes
	(builtins.fetchurl { url = https://st.suckless.org/patches/solarized/st-no_bold_colors-0.8.1.diff ; })
	(builtins.fetchurl { url = https://st.suckless.org/patches/solarized/st-solarized-both-20190128-3be4cf1.diff ; })
      ];
    })
```

I have modified the `config.h` file to my desires, and as you can see, I'm running 4 patches, and it build and works fine.

Well as I said: this is my first ever contribution to `nixpkgs`, so if I'm doing this wrong, no issues I'll remove this PR!

Thanks to you all.
