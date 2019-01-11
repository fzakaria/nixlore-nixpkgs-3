From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GNOME Flashback support
Date: Fri, 11 Jan 2019 17:44:21 +0000
Message-ID: <47451.c453598861@nixpkgs.nixlore.dev>
In-Reply-To: <47451@nixpkgs.nixlore.dev>
References: <47451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47451#issuecomment-453598861
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The real directory is `PANEL_APPLETS_DIR`:

Yes, I am aware of that. Unfortunately, we cannot use that, since each package on Nix is installed into its own immutable prefix, so we would not be able to add `gnome-applets` or other packages once `gnome-panel` was build.

The only way around it is to patch the program to rely on `XDG_DATA_DIRS` or other environment variable.
