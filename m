From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.0-rc4 -> 1.2.0-rc6
Date: Sun, 15 Jul 2018 21:18:11 +0000
Message-ID: <43584.rc202554869@nixpkgs.nixlore.dev>
In-Reply-To: <43584.patch.d9d74223e217@nixpkgs.nixlore.dev>
References: <43584@nixpkgs.nixlore.dev> <43584.patch.d9d74223e217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43584#discussion_r202554869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
> @@ -1,17 +1,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "LMMS";
>      repo = "lmms";
>      rev = "v${version}";
> -    sha256 = "1n3py18zqbvfnkdiz4wc6z60xaajpkd3kn1wxmby5dmc4vccvjj5";
> +    sha256 = "1pqir5srfrknfd8nmbz565ymq18ffw8d8k9pbmzggaxvlcr12b25";
> +    fetchSubmodules = true;

This was required because some some dependencies were vendored.
