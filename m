From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting profile picture in gnome-control-center no longer works
Date: Sat, 26 Feb 2022 13:36:22 +0000
Message-ID: <85357.c1052126755@nixpkgs.nixlore.dev>
In-Reply-To: <85357@nixpkgs.nixlore.dev>
References: <85357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85357#issuecomment-1052126755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tad-lispy I would try something like `systemd.services.accounts-daemon.serviceConfig.PrivateTmp = false;`.

I am also backporting the patch in https://github.com/NixOS/nixpkgs/pull/161966. Would appreciate if someone here could test it.
