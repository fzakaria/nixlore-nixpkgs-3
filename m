From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x3270: init at 4.0ga9
Date: Sun, 02 Feb 2020 10:44:11 +0000
Message-ID: <79072.rc373835820@nixpkgs.nixlore.dev>
In-Reply-To: <79072.patch.c375dc788d3c@nixpkgs.nixlore.dev>
References: <79072@nixpkgs.nixlore.dev> <79072.patch.c375dc788d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79072#discussion_r373835820
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/x3270/default.nix b/pkgs/applications/misc/x3270/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "1gv69iqdb0xv0bpxavzl5ill136sjgc35idd75769l9gli5i2x51";
> +  };
> +
> +  patches = [
> +    ./0001-strip-bin-prefix.patch
> +  ];
> +
> +  buildPhase = "make unix";

What about:
```suggestion
  buildFlags = "unix";
```
