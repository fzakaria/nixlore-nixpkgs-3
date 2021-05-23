From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging for Gnome Games (libretro frontend)
Date: Sun, 23 May 2021 19:14:47 +0000
Message-ID: <68863.c846611000@nixpkgs.nixlore.dev>
In-Reply-To: <68863@nixpkgs.nixlore.dev>
References: <68863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68863#issuecomment-846611000
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou You are missing `wrapGAppsHook` as per https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-missing-schema.

Also, it might be more convenient to use the patch from the PR, otherwise you will also need to install Tracker 2 as systemd service, which requires more plumbing outside of NixOS/home-manager.
