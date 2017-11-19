From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pykde4: init at 4.14.3
Date: Sun, 19 Nov 2017 18:26:56 +0000
Message-ID: <30985.rc151873089@nixpkgs.nixlore.dev>
In-Reply-To: <30985.patch.53a130dd0673@nixpkgs.nixlore.dev>
References: <30985@nixpkgs.nixlore.dev> <30985.patch.53a130dd0673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30985#discussion_r151873089
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykde4/default.nix b/pkgs/development/python-modules/pykde4/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [ pyqt4 ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    platforms = platforms.linux;
> +    description = "Python bindings for KDE";
> +    license = "GPL";

Could we use a license or licenses from `lib.licenses`? `"GPL"` is ambiguous.
