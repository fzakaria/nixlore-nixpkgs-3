From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchRepoProject: fixes; more options
Date: Wed, 31 May 2017 12:52:41 +0000
Message-ID: <24347.rc119345806@nixpkgs.nixlore.dev>
In-Reply-To: <24347.patch.50d964d105d3@nixpkgs.nixlore.dev>
References: <24347@nixpkgs.nixlore.dev> <24347.patch.50d964d105d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24347#discussion_r119345806
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
> @@ -40,7 +63,6 @@ stdenv.mkDerivation {
>    ];
>  
>    buildInputs = [git gitRepo cacert] ++ optional (gnupg != null) [gnupg] ;

Should not this have been `optional (gnupg != null) gnupg` or `optionals (gnupg != null) [gnupg]`?
