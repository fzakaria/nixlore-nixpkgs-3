From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Fri, 12 Mar 2021 22:00:59 +0000
Message-ID: <88767.c797781055@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-797781055
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was able to get Phosh to start on the latest master (started directly without a display manager), with the changes [here](https://github.com/zhaofengli/nixpkgs/commits/librem). Some notes:

- wlroots needs to be patched ([Upstream report](https://source.puri.sm/Librem5/phosh/-/issues/422), [Alpine patch](https://gitlab.alpinelinux.org/alpine/aports/-/merge_requests/14522))
- Phosh depends on gnome-shell's GSettings schemas

One thing I don't understand is that gnome-session can't seem to find Phosh's session file. At the end of [the launch script](https://source.puri.sm/Librem5/phosh/-/blob/master/data/phosh.in) it tries to run `gnome-session` in a new login shell to start Phosh itself. Phosh's `share` directory is added to `XDG_DATA_DIRS` in the wrapper, so it should theoretically be able to find the session file. However, [the debug log](https://gist.github.com/zhaofengli/c21e951af19646a0c5b7601d2c749c87) showed otherwise, with `gnome-session` searching in paths different from what I'd expect from `XDG_DATA_DIRS`. Can someone shed some light here? I'm currently testing by copying Phosh's session file to the user's session directory.

Shall we play Reversi?
https://user-images.githubusercontent.com/2189609/111002576-910fb680-833a-11eb-8df9-2c31bf4e7314.jpg
