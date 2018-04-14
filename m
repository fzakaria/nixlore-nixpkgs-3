From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 14:38:35 +0000
Message-ID: <38936.rc181554029@nixpkgs.nixlore.dev>
In-Reply-To: <38936.rc181553984@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev> <38936.rc181553984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#discussion_r181554029
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/testssl/default.nix b/pkgs/applications/networking/testssl/default.nix
> @@ -12,21 +10,23 @@ in stdenv.mkDerivation rec {
>      owner = "drwetter";
>      repo = "testssl.sh";
>      rev = "v${version}";
> -    sha256 = "0pfp7r4jhvkh06vawqlvq7vp4imwp6dpq6jx8m0k3j85ywwp45pd";
> +    sha256 = "0zgj9vhd8fv3a1cn8dxqmjd8qmgryc867gq7zbvbr41lkqc06a1r";
>    };
>  
> +  buildInputs = [ coreutils openssl ];

I didn't know that nix picked that up automatically, removed.
