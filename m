From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: init at 1.4
Date: Sat, 14 Jan 2017 12:08:51 +0000
Message-ID: <21870.rc96114673@nixpkgs.nixlore.dev>
In-Reply-To: <21870.rc96113641@nixpkgs.nixlore.dev>
References: <21870@nixpkgs.nixlore.dev> <21870.rc96113641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21870#discussion_r96114673
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gdm/default.nix b/pkgs/development/tools/gdm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.4";
> +
> +  goPackagePath = "github.com/sparrc/gdm";
> +
> +  src = fetchgit {
> +    url = "https://github.com/sparrc/gdm";
> +    sha256 = "0kpqmbg144qcvd8k88j9yx9lrld85ray2viw161xajafk16plvld";
> +    rev = version;

oh, usually I replace fetchgit manually. However in this case I forgot it. @kamilchm if you take a look at how `nix-prefetch-zip` is implemented, it should be also possible to generate `fetchFromGitHub` for dependencies (the hash is calculated using the content of the directory, which should be the same as fresh checkout of the local repo). This should you also give a nice speed-up because fetchgit is kind of slow for both downloading and disk i/o.
