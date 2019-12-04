From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: 5.50 -> 5.52
Date: Wed, 04 Dec 2019 19:36:55 +0000
Message-ID: <74995.rc353942302@nixpkgs.nixlore.dev>
In-Reply-To: <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
References: <74995@nixpkgs.nixlore.dev> <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74995#discussion_r353942302
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -1,49 +1,36 @@
> [...]
> -    sha256 = "048r91vx9gs5nwwbah2s0xig04nwk14c5s0vb7qmaqdvighsmz2z";
> +    url = "mirror://kernel/linux/bluetooth/${pname}-${version}.tar.xz";
> +    sha256 = "02jng21lp6fb3c2bh6vf9y7cj4gaxwk29dfc32ncy0lj0gi4q57p";
>    };
>  
>    pythonPath = with python3.pkgs; [
> -    dbus-python pygobject2 pygobject3 recursivePthLoader
> +    dbus-python pygobject3 recursivePthLoader

Can you make the dependencies one per line.
