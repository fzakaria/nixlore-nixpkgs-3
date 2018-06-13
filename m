From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: fix the build
Date: Wed, 13 Jun 2018 07:42:23 +0000
Message-ID: <41907.rc194982946@nixpkgs.nixlore.dev>
In-Reply-To: <41907.rc194981757@nixpkgs.nixlore.dev>
References: <41907@nixpkgs.nixlore.dev> <41907.rc194981757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41907#discussion_r194982946
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs = [ autoPatchelfHook makeWrapper ];
> -  propagatedBuildInputs = [ libunwind libuuid icu curl cacert less openssl ];
> +  propagatedBuildInputs = [ cacert less ] ++ libraries;

Perhaps I don't fully understand that part yet. The intention here was to submit that those are runtime dependencies, and not explosively build-time ones. If there's another, correct way to do this, please let me know.
