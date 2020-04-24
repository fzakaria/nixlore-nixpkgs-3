From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 24 Apr 2020 01:16:37 +0000
Message-ID: <84117.rc414226210@nixpkgs.nixlore.dev>
In-Reply-To: <84117.r399579071@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.r399579071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r414226210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +mkDerivation rec {
> +  pname = "yuzu-mainline";
> +  version = "unstable-2020-04-13";
> +
> +  src = fetchFromGitHub {
> +    owner = "yuzu-emu";
> +    repo = "${pname}";

`repo = pname;`

But if you decide to rename to just yuzu, you could do:
`repo = "${pname}-mainline";`
