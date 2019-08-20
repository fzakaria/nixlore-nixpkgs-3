From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] castget: init at 1_2_4
Date: Tue, 20 Aug 2019 12:07:08 +0000
Message-ID: <65492.rc315651617@nixpkgs.nixlore.dev>
In-Reply-To: <65492.rc314999627@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev> <65492.rc314999627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492#discussion_r315651617
X-GitHub-Login: timokau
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

Weird that they don't mention that in the README. Can you replace the `touch` by `automake --add-missing` to be more robust and better match the intent? Also, this should be done in `preAutoreconf` instead of `prePatch` since its an extension to the autoreconf phase.
