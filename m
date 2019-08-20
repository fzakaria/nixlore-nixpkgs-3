From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] castget: init at 1_2_4
Date: Tue, 20 Aug 2019 05:37:34 +0000
Message-ID: <65492.rc315512844@nixpkgs.nixlore.dev>
In-Reply-To: <65492.rc314999627@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev> <65492.rc314999627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492#discussion_r315512844
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mlj";
> +    repo = pname;
> +    rev = "rel_${version}";
> +    sha256 = "1pfrjmsikv35cc0praxgim26zq4r7dfp1pkn6n9fz3fm73gxylyv";
> +  };
> +  prePatch = ''
> +    touch NEWS

Otherwise, `autoreconf` fails with:

```
Makefile.am: error: required file './NEWS' not found
Makefile.am: error: required file './README' not found
Makefile.am: error: required file './ChangeLog' not found
```
