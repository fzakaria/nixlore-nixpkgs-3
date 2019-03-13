From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-keysign: init at 1.0.1
Date: Wed, 13 Mar 2019 22:48:31 +0000
Message-ID: <57000.rc265361876@nixpkgs.nixlore.dev>
In-Reply-To: <57000.patch.ad72ce9c2ba6@nixpkgs.nixlore.dev>
References: <57000@nixpkgs.nixlore.dev> <57000.patch.ad72ce9c2ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57000#discussion_r265361876
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnome-keysign/default.nix b/pkgs/tools/security/gnome-keysign/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    rev = version;
> +    sha256 = "0iy70dskd7wly37lpb2ypd9phhyml5j3c7rzajii4f2s7zgb3abg";
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook ] ++ (with python3.pkgs; [
> +    lxml Babel
> +  ]);
> +  buildInputs = [

Why aren't attributes in `gnome` etc things not on separated newlines?
Helps with merge conflicts.
