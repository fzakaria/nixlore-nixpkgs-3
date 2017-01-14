From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: init at 1.4
Date: Sat, 14 Jan 2017 11:32:24 +0000
Message-ID: <21870.rc96114186@nixpkgs.nixlore.dev>
In-Reply-To: <21870.rc96113641@nixpkgs.nixlore.dev>
References: <21870@nixpkgs.nixlore.dev> <21870.rc96113641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21870#discussion_r96114186
X-GitHub-Login: kamilchm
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

I think the reason for not using `fetchFromGitHub` could be how `go2nix` generated it :-/ I need to implement it there to make maintainers life easier.
