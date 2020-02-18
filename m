From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ogdf: init at 2020.02
Date: Tue, 18 Feb 2020 22:39:37 +0000
Message-ID: <80143.rc380978259@nixpkgs.nixlore.dev>
In-Reply-To: <80143.patch.7f32c5ab381d@nixpkgs.nixlore.dev>
References: <80143@nixpkgs.nixlore.dev> <80143.patch.7f32c5ab381d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80143#discussion_r380978259
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogdf/default.nix b/pkgs/development/libraries/ogdf/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "catalpa-202002";
> +    sha256 = "0drrs8zh1097i5c60z9g658vs9k1iinkav8crlwk722ihfm1vxqd";
> +  };
> +
> +  hardeningDisable = [ "all" ];

Can you provide a more specific list of disabled hardening options? If you really sure that it must be "all", then can you, perhaps, add some comment explaining why you think this is the most appropriate?
