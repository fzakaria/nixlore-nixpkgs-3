From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jellyfin-mpv-shim: support darwin
Date: Sun, 27 Dec 2026 05:42:40 +0000
Message-ID: <604033.rc5064721924@nixpkgs.nixlore.dev>
In-Reply-To: <604033.patch.8b60ea741709@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev> <604033.patch.8b60ea741709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#discussion_r5064721924
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227054240.TVRyxcZhstDVprLmArasNGyHxmH8Es7WCtpssiApLd4@z>

> diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/darwin-posix-config.patch b/pkgs/by-name/je/jellyfin-mpv-shim/darwin-posix-config.patch

Please remove this. The patch is malformed and only works by accident.

The reasoning for the XDG move doesn't seem to hold up either: `home.file` can write to `Library/Application Support/jellyfin-mpv-shim/`, and the home-manager module is linux-only anyway.
