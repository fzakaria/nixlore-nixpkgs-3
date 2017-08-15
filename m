From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.40.0 -> 0.41.2
Date: Tue, 15 Aug 2017 07:09:45 +0000
Message-ID: <28267.rc133128462@nixpkgs.nixlore.dev>
In-Reply-To: <28267.patch.4fb22bb622c5@nixpkgs.nixlore.dev>
References: <28267@nixpkgs.nixlore.dev> <28267.patch.4fb22bb622c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28267#discussion_r133128462
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -1,14 +1,16 @@
> [...]
>  
>    src = python3Packages.fetchPypi {
>      inherit pname version;
> -    sha256 = "1hb6y5phzd5738rlpz78w8hfzk7sbxj81551mb7bbkkqz8ql1gjw";
> +    sha256 = "0p69hir68ar3nzrjn0zjsnyzq181b0kq6arrcmxqpzl7g5qhf5xd";
>    };
>  
> +  propagatedBuildInputs = [ ninja ];

Why add `ninja`? I know `ninja` is typically used to eventually build the code, but `meson` works fine without `ninja`, right?
