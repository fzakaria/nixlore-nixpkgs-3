From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] beets: use new essentia package for absubmit plugin
Date: Fri, 04 Oct 2019 12:50:35 +0000
Message-ID: <70392.rc331483672@nixpkgs.nixlore.dev>
In-Reply-To: <70392.patch.c7da4dc81b13@nixpkgs.nixlore.dev>
References: <70392@nixpkgs.nixlore.dev> <70392.patch.c7da4dc81b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70392#discussion_r331483672
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -6,52 +6,56 @@
> [...]
> -, enablePlaylist       ? true
> -, enableReplaygain     ? true, bs1770gain ? null
> -, enableSonosUpdate    ? true
> -, enableSubsonicupdate ? true
> -, enableThumbnails     ? true
> -, enableWeb            ? true
> +, enableAcousticbrainz        ? true
> +# The closure size will grow rather big if this'll be enabled

By how much is the closure size increased if it is enabled? Eg. what's the diff between `nix path-info -rs` against enabled/disabled version?
