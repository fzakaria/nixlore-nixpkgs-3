From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypipe: init at 0.6.1
Date: Sat, 31 Aug 2019 11:04:33 +0000
Message-ID: <67713.rc319720278@nixpkgs.nixlore.dev>
In-Reply-To: <67713.rc319713948@nixpkgs.nixlore.dev>
References: <67713@nixpkgs.nixlore.dev> <67713.rc319713948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67713#discussion_r319720278
X-GitHub-Login: primeos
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

Oh, sorry! My bad, I've completely missed that and was surprised about the change :o :D

Thanks for paying better attention!

(Note: I'll keep `unstable` in `pname` for now as this is afaik the preferred solution, see https://github.com/NixOS/nixpkgs/pull/67460#discussion_r317415142)
