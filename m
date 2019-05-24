From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Fri, 24 May 2019 11:34:01 +0000
Message-ID: <61979.rc287322349@nixpkgs.nixlore.dev>
In-Reply-To: <61979.rc287321290@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev> <61979.rc287321290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#discussion_r287322349
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "2.5";
> +  name = "vnote-v${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "tamlok";
> +    repo = "vnote";
> +    fetchSubmodules = true;
> +    rev = "8d780bd5898464139e252623ffaccd966e093ff1";

It pulls sources and not artifacts by tag. That is why it is directly referencing specific revision associated with the release.
