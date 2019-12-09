From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: gsettings executed from sway/config fails
Date: Mon, 09 Dec 2019 17:26:41 +0000
Message-ID: <67704.c563344512@nixpkgs.nixlore.dev>
In-Reply-To: <67704@nixpkgs.nixlore.dev>
References: <67704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67704#issuecomment-563344512
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diagnosis is correct.

We solve the issue in GNOME Photos test by wrapping GSettings tool:

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installed-tests/gnome-photos.nix#L11-L25

The proper solution is https://github.com/NixOS/nixpkgs/pull/71079 using https://github.com/NixOS/nixpkgs/issues/54150
