From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: Packaging a Godot binary and running it only displays a gray window.
Date: Wed, 06 Nov 2019 09:32:19 +0000
Message-ID: <21743.c550225570@nixpkgs.nixlore.dev>
In-Reply-To: <21743@nixpkgs.nixlore.dev>
References: <21743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21743#issuecomment-550225570
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue when trying to play [Hardcoded](https://yoplatz.itch.io/hardcodeddemo) after [following the usual patchelf process](https://nixos.wiki/wiki/Packaging/Binaries). @rzetterberg’s idea worked for me, though I didn’t bother writing a derivation, and I had no way to export the game because I’m not one of the authors.

1. redownload the game to undo the changes made by patchelf
2. chmod +x path/to/game
3. steam-run path/to/game

![Screenshot_at_2019-11-06-19-53-52](https://user-images.githubusercontent.com/465303/68286035-7c7f3680-00d4-11ea-947a-5d584145b0a0.png)

![Screenshot_at_2019-11-06-20-24-41](https://user-images.githubusercontent.com/465303/68286040-7ee19080-00d4-11ea-8d95-595ba813ee48.png)
