From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enum4linux: init at 0.8.9
Date: Sat, 25 Jan 2020 01:16:22 +0000
Message-ID: <78311.rc370902413@nixpkgs.nixlore.dev>
In-Reply-To: <78311.patch.6e83d1687eb1@nixpkgs.nixlore.dev>
References: <78311@nixpkgs.nixlore.dev> <78311.patch.6e83d1687eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78311#discussion_r370902413
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enum4linux/default.nix b/pkgs/tools/security/enum4linux/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    wrapProgram $out/bin/enum4linux.pl \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ samba perl openldap ]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A tool for enumerating information from Windows and Samba systems";
> +    homepage = "https://labs.portcullis.co.uk/tools/enum4linux/";
> +    # https://github.com/portcullislabs/enum4linux/blob/master/COPYING.ENUM4LINUX

Needed?
