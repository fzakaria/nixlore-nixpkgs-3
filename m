From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alttab: init at 1.4.0
Date: Fri, 10 May 2019 08:57:03 +0000
Message-ID: <61228.rc282801635@nixpkgs.nixlore.dev>
In-Reply-To: <61228.rc282796855@nixpkgs.nixlore.dev>
References: <61228@nixpkgs.nixlore.dev> <61228.rc282796855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61228#discussion_r282801635
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/alttab/default.nix b/pkgs/tools/X11/alttab/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "1.4.0";
> +
> +  name = "alttab-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "sagb";
> +    repo = name;

Ouch... Thanks for catching this! I changed the `name` to its current definition at some point... Apparently this didn't tried to fetch from GitHub again.

If I understand the `pname` mechanics right, it should be enough to set `pname = "alttab"` above and set `repo = pname` instead, right?
