From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.11 -> 0.4.12
Date: Wed, 05 Jul 2017 17:58:44 +0000
Message-ID: <27150.rc125714876@nixpkgs.nixlore.dev>
In-Reply-To: <27150.patch.5b9f4e160d3e@nixpkgs.nixlore.dev>
References: <27150@nixpkgs.nixlore.dev> <27150.patch.5b9f4e160d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27150#discussion_r125714876
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -1,28 +1,30 @@
> [...]
> -    rev = commit;
> -    sha256 = "13zycybf23yvf3hkf9zgw9gbc1y4ifzxaf7sll69bsn24fcyq961";
> +    inherit rev sha256;
>    };
>  
>    patchPhase = ''
> -    echo >commit_hash.txt ${commit}
> +    echo >commit_hash.txt ${rev}

Requires quotes and almost nobody writes the I/O redirection that way.
