From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.3.9 -> 1.4
Date: Thu, 19 Apr 2018 14:37:46 +0000
Message-ID: <39095.rc182769228@nixpkgs.nixlore.dev>
In-Reply-To: <39095.rc182517309@nixpkgs.nixlore.dev>
References: <39095@nixpkgs.nixlore.dev> <39095.rc182517309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39095#discussion_r182769228
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/visualvm/default.nix b/pkgs/development/tools/java/visualvm/default.nix
> @@ -1,27 +1,26 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "visualvm-1.3.9";
> +  name = "visualvm-1.4";
>  
>    src = fetchzip {
> -    url = "https://github.com/visualvm/visualvm.src/releases/download/1.3.9/visualvm_139.zip";
> -    sha256 = "1gkdkxssh51jczhgv680i42jjrlia1vbpcqhxvf45xcq9xj95bm5";
> +    url = "https://github.com/visualvm/visualvm.src/releases/download/1.4/visualvm_14.zip";

The quick way is to just perturb the hash while you're trying things out ... or maybe use `nix-prefetch-url -A ...` which should ensure the fetcher actually runs. Anyway, this is not all that important, so I'd be happy to integrate this as-is,. the version string reuse can be iterated upon later.
