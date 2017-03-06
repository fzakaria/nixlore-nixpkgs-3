From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libqmlbind: init at 0.2.0
Date: Mon, 06 Mar 2017 10:01:40 +0000
Message-ID: <23547.rc104378522@nixpkgs.nixlore.dev>
In-Reply-To: <23547.patch.de8901a85fcf@nixpkgs.nixlore.dev>
References: <23547@nixpkgs.nixlore.dev> <23547.patch.de8901a85fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23547#discussion_r104378522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmlbind/default.nix b/pkgs/development/libraries/libqmlbind/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "libqmlbind-${version}";
> +  version = "0.2.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/seanchas116/libqmlbind";
> +    rev = "7ca90d1993934cd7748da7ed89484802290b9489";

The following should also work here:

```
rev = "refs/tags/v${version}";
```
