From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.3.9 -> 1.4
Date: Wed, 18 Apr 2018 18:00:17 +0000
Message-ID: <39095.rc182517309@nixpkgs.nixlore.dev>
In-Reply-To: <39095.patch.a6ddd639500f@nixpkgs.nixlore.dev>
References: <39095@nixpkgs.nixlore.dev> <39095.patch.a6ddd639500f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39095#discussion_r182517309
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

Not a blocker but you could attempt to re-use the `version` attribute here to simplify bumps. It seems you could simply remove the dots in the version string for the archive basename.
