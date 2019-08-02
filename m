From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Fri, 02 Aug 2019 20:07:40 +0000
Message-ID: <65775.rc310280490@nixpkgs.nixlore.dev>
In-Reply-To: <65775.rc310023362@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.rc310023362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r310280490
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hocr-tools/default.nix b/pkgs/development/python-modules/hocr-tools/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tmbdev";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "14f9hkp7pr677085w8iidwd0la9cjzy3pyj3rdg9b03nz9pc0w6p";
> +  };
> +
> +  doCheck = false;

Added comment. it's due to sandboxing. The test framework uses git clone... https://github.com/tmbdev/hocr-tools/blob/master/test/tsht
