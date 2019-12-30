From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luckybackup: init at 0.5.0
Date: Mon, 30 Dec 2019 22:48:21 +0000
Message-ID: <76682.rc362114942@nixpkgs.nixlore.dev>
In-Reply-To: <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
References: <76682@nixpkgs.nixlore.dev> <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76682#discussion_r362114942
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/luckybackup/default.nix b/pkgs/tools/backup/luckybackup/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/luckybackup/${version}/source/${pname}-${version}.tar.gz";
> +    sha256 = "0nwjsk1j33pm8882jbj8h6nxn6n5ab9dxqpqkay65pfbhcjay0g8";
> +  };
> +
> +  buildInputs = [ pkgconfig libtool rsync ssh ];
> +  
> +  prePatch = ''sed -i -e "s|/usr|$out|" luckybackup.pro'';

@Ma27 or anyone else:

Can someone help me here?
Is there a more "safe" way to do that patching? Something like a Nix function or script?
