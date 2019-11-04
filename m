From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: thunderbird + enigmail not able to interact with gpg agent due to non-gui pinentry
Date: Mon, 04 Nov 2019 09:36:56 +0000
Message-ID: <72765.c549277511@nixpkgs.nixlore.dev>
In-Reply-To: <72765@nixpkgs.nixlore.dev>
References: <72765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72765#issuecomment-549277511
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you enable gnupg agent, you should have pinentry based on your desktop environment:

https://github.com/NixOS/nixpkgs/blob/cdc5bcdea543406814bbf12f3efefa8358065cc7/nixos/modules/programs/gnupg.nix#L11-L20

If you are getting curses, that must be caused by `pinentry-gnome` pointing to a wrong output, I do not think we use it anywhere else. It should be fixed by https://github.com/NixOS/nixpkgs/commit/1c74b29b05a55f1a66afb595fd5796cb52879aa3. 

I would say if you were getting curses, the pinentry was being set correctly, so maybe you need to run `systemctl --user daemon-reload` or `systemctl --user restart gnupg-agent`.
