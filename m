From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: init at 0.3.1
Date: Wed, 01 Jan 2020 01:19:14 +0000
Message-ID: <76759.rc362297140@nixpkgs.nixlore.dev>
In-Reply-To: <76759.patch.a66ba6d48656@nixpkgs.nixlore.dev>
References: <76759@nixpkgs.nixlore.dev> <76759.patch.a66ba6d48656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76759#discussion_r362297140
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "wf-shell";
> +  version = "0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "WayfireWM";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0xgr5lgrhdab3qm24z0ws1b7xz1mhf6m1gxzgj5wpr4pc7iwc7lw";

Use `fetchSubmodules = true` here rather than doing it by hand.
