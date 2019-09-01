From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Sun, 01 Sep 2019 22:21:25 +0000
Message-ID: <62137.c526958279@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-526958279
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` is not sandboxed at all. It can run in a clean environment (like `env -i`) when you supply `--pure` flag to it but that’s all.

I can confirm that VLC is indeed loaded on NixOS without `nix-shell` as I do not have VLC installed but I see [errors from VLC](https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-511083223) when I try to play the video.

How does the failure manifest for you? Do you see the player but it does not play? What do you have in console?
