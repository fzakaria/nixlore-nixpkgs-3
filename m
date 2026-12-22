From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-thumbnailer-apk: init at 2.0
Date: Tue, 22 Dec 2026 21:00:43 +0000
Message-ID: <603413.rc5023852368@nixpkgs.nixlore.dev>
In-Reply-To: <603413.patch.ffb27f774eb1@nixpkgs.nixlore.dev>
References: <603413@nixpkgs.nixlore.dev> <603413.patch.ffb27f774eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603413#discussion_r5023852368
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222210043.Z6mDon55g8BLmcNNyDR8f15JPrpDrokKM7ht-ZVaJXM@z>

> diff --git a/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix b/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "z3ntu";
> +    repo = "kde-thumbnailer-apk";
> +    rev = "v${version}";

You're fetching by tag, I'd use `tag = `.
