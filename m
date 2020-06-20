From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Sat, 20 Jun 2020 11:55:33 +0000
Message-ID: <88928.r434423476@nixpkgs.nixlore.dev>
In-Reply-To: <88928@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#pullrequestreview-434423476
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The history looks good now, thanks.
The wrapping is not quiet right, though: `makeWrapperArgs` is an argument specific of python builder so it's actualy doing nothing in this case. You have to call `wrapProgram` manually, see for example this [package](https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/applications/window-managers/i3/blocks-gaps.nix).
Tip: to check if the program is wrapped open it with a text editor (like `vi result/bin/something`). If it's a shell script it's wrapped, otherwise it's not.
