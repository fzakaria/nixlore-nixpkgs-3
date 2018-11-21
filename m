From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Wed, 21 Nov 2018 18:57:30 +0000
Message-ID: <50851.rc235505902@nixpkgs.nixlore.dev>
In-Reply-To: <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev> <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#discussion_r235505902
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "1.48.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/dvorka/mindforger/releases/download/1.48.0/mindforger_${version}.tgz";
> +    sha256 = "1wlrl8hpjcpnq098l3n2d1gbhbjylaj4z366zvssqvmafr72iyw4";
> +  };
> +
> +  nativeBuildInputs = [ qmake coreutils] ;

`coreutils` not necessary with @dtzWill patch 
(remove it on the first line too)
