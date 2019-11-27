From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 17:37:36 +0000
Message-ID: <71300.c559186017@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559186017
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is some random observations I have done that might or might not be interesting:

For kitty: `/run/current-system/sw/share/terminfo/x/xterm-kitty -> /nix/store/n0fkik6g64740fcfwphiabnd7shj85am-kitty-0.14.6-terminfo/share/terminfo/x/xterm-kitty`

where as for alacritty: `/run/current-system/sw/share/terminfo/a/alacritty -> /nix/store/zp8v7wkbplvmzyds87icn1rk070hizdc-ncurses-6.1-20190112/share/terminfo/a/alacritty`

This is especially strange considering these directories exists:

```
$ ls /nix/store/*alacritty*terminfo
/nix/store/2ki5rvfrh0lzz78m00ggppiv1xxzbrkg-alacritty-0.3.3-terminfo:
share

/nix/store/32yzisc71yn3lan4f1b1f4fbgm9zgjgp-alacritty-0.3.3-terminfo:
share

/nix/store/8apxkx80v9s6vwc4s6dpqss98197j65z-alacritty-0.3.3-terminfo:
share

/nix/store/b4192d8wbqap9pv9pcq414a9z9haqpy5-alacritty-0.3.3-terminfo:
share

/nix/store/jnvkygqhci84rfgwlrbc2scf8p7mnfax-alacritty-0.3.3-terminfo:
share

/nix/store/l7l50g0s7mnsik1qf6b439jgsh75xigp-alacritty-0.3.3-terminfo:
share

/nix/store/m8zhybd1kzm4fmxxqzbm60lnzl0x5lqy-alacritty-0.3.3-terminfo:
share

/nix/store/myil59q6lmmiwg7d0l41yhp7g0k6ycfw-alacritty-0.3.3-terminfo:
share

/nix/store/r2wz47kyb1ddrzwajhgfmmpn9w1vvjif-alacritty-0.3.3-terminfo:
share
```

There is also something strange with the terminfo files themselves (notice the 32 bit thing):

```
$ file /nix/store/2ki5rvfrh0lzz78m00ggppiv1xxzbrkg-alacritty-0.3.3-terminfo/share/terminfo/a/alacritty
/nix/store/2ki5rvfrh0lzz78m00ggppiv1xxzbrkg-alacritty-0.3.3-terminfo/share/terminfo/a/alacritty: Compiled terminfo entry "alacritty"
$ file /nix/store/zp8v7wkbplvmzyds87icn1rk070hizdc-ncurses-6.1-20190112/share/terminfo/a/alacritty
/nix/store/zp8v7wkbplvmzyds87icn1rk070hizdc-ncurses-6.1-20190112/share/terminfo/a/alacritty: Compiled 32-bit terminfo entry "alacritty"
$ file /nix/store/n0fkik6g64740fcfwphiabnd7shj85am-kitty-0.14.6-terminfo/share/terminfo/x/xterm-kitty
/nix/store/n0fkik6g64740fcfwphiabnd7shj85am-kitty-0.14.6-terminfo/share/terminfo/x/xterm-kitty: Compiled terminfo entry "xterm-kitty"
```
