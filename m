From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl.sh: init at 2.9.5-1
Date: Sat, 23 Sep 2017 10:01:01 +0000
Message-ID: <29694.rc140630452@nixpkgs.nixlore.dev>
In-Reply-To: <29694.patch.02d9d40d99d5@nixpkgs.nixlore.dev>
References: <29694@nixpkgs.nixlore.dev> <29694.patch.02d9d40d99d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29694#discussion_r140630452
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/testssl/default.nix b/pkgs/applications/networking/testssl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "2.9.5-1";
> +  name = "testssl.sh-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "drwetter";
> +    repo = "testssl.sh";
> +    rev = "ed88add923139e0c8cf4d9cf59d6f9e6cf5326cf";

`rev = "v${version}";` works.
