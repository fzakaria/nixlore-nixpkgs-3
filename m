From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypipe: init at 0.6.1
Date: Sat, 31 Aug 2019 10:47:45 +0000
Message-ID: <67713.rc319719768@nixpkgs.nixlore.dev>
In-Reply-To: <67713.rc319713948@nixpkgs.nixlore.dev>
References: <67713@nixpkgs.nixlore.dev> <67713.rc319713948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67713#discussion_r319719768
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/waypipe/default.nix b/pkgs/applications/networking/remote/waypipe/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "waypipe-unstable";
> +  version = "0.6.1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "mstoeckl";
> +    repo = pname;

I mean, pname is set to "waypipe-unstable". So we should use `repo = "waypipe"` for now.

Or maybe it's better to do
```
  pname = "waypipe";
  version = "unstable-0.6.1";
```
