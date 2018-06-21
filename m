From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 13:53:45 +0000
Message-ID: <42325.rc197141203@nixpkgs.nixlore.dev>
In-Reply-To: <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197141203
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tepl/default.nix b/pkgs/development/libraries/tepl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    url = "mirror://gnome/sources/${pname}/${gnome3.versionBranch version}/${pname}-${version}.tar.xz";
> +    sha256 = "13kflywpc6iyfpc9baaa54in5vzn4p7i3dh9pr2ival2nkxfnkp2";
> +  };
> +
> +  passthru.updateScript = gnome3.updateScript { packageName = pname; };
> +
> +  nativeBuildInputs = [
> +    amtk

Should these be in native inputs?
