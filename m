From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpilight: init at 1.1
Date: Mon, 01 Apr 2019 14:26:06 +0000
Message-ID: <56220.rc270893244@nixpkgs.nixlore.dev>
In-Reply-To: <56220.patch.4cae259fceeb@nixpkgs.nixlore.dev>
References: <56220@nixpkgs.nixlore.dev> <56220.patch.4cae259fceeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56220#discussion_r270893244
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/acpilight/default.nix b/pkgs/misc/acpilight/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  makeFlags = [ "DESTDIR=$(out) prefix=" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://gitlab.com/wavexx/acpilight";
> +    description = "ACPI backlight control";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ "smakarov" ];

Shouldn't this be without quotes?
