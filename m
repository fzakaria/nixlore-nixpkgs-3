From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 04:35:39 +0000
Message-ID: <48637.rc248536536@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248523328@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248523328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248536536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/desktop/extra-elementary-contracts/default.nix b/pkgs/desktops/elementary/desktop/extra-elementary-contracts/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "a05dfb00695854163805b666185e3e9f31b6eb83";
> +    sha256 = "0fkaf2w4xg0n9faj74rgzy7gvd3yz112l058b157a3pr39vpci7g";
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./exec-path.patch;
> +      file_roller = "${file-roller}";

That’s what we get for relying on Bash. We need https://github.com/NixOS/nixpkgs/issues/28086
