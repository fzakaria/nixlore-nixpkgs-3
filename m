From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays should not require default.nix
Date: Sat, 07 Oct 2017 10:33:26 +0000
Message-ID: <30159.c334925723@nixpkgs.nixlore.dev>
In-Reply-To: <30159@nixpkgs.nixlore.dev>
References: <30159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30159#issuecomment-334925723
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vyp I think your issue is unrelated to overlays, but due to where you invoke your command. You can only use commands with `--attr` or `-A` on a Nix expression or a tree of Nix expressions. If you execute what you've shown in your home, which does not have a `default.nix`, then it will fail, simply because there is Nix expression.

@dermetfan are you doing the same?
