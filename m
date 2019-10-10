From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delly: init at 0.8.1
Date: Thu, 10 Oct 2019 02:42:27 +0000
Message-ID: <70871.rc333309245@nixpkgs.nixlore.dev>
In-Reply-To: <70871.rc333262902@nixpkgs.nixlore.dev>
References: <70871@nixpkgs.nixlore.dev> <70871.rc333262902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70871#discussion_r333309245
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/delly/default.nix b/pkgs/applications/science/biology/delly/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      url = "https://github.com/dellytools/${pname}.git";
> +      rev = "1da97218e5324c00acb2bb33b0e7985fad4d8079";
> +      sha256 = "0ip6x1g5dr7j8w3qhvg4d1p4ix88mcx0jjb01zsnaaxq3gbh3b09";
> +  };
> +
> +  buildInputs = [ zlib htslib bzip2 lzma ncurses boost ];
> +
> +  buildPhase = ''

No need to use export, just set the attribute:
```nix
stdenv.mkDerivation {
  # ...

  EBROOTHTSLIB = htslib;

  # ...
}
```
