From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Spidermonkey 60 bump
Date: Tue, 15 Oct 2019 12:51:11 +0000
Message-ID: <71174.rc334930999@nixpkgs.nixlore.dev>
In-Reply-To: <71174.patch.231432e93c67@nixpkgs.nixlore.dev>
References: <71174@nixpkgs.nixlore.dev> <71174.patch.231432e93c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71174#discussion_r334930999
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/60.nix b/pkgs/development/interpreters/spidermonkey/60.nix
> @@ -4,23 +4,26 @@
> [...]
> +  outputs = [ "out" "dev" ];
> +  setOutputFlags = false; # Configure script only understands --includedir
> +
>    buildInputs = [ readline zlib icu ];
>    nativeBuildInputs = [ autoconf213 pkgconfig perl which python2 zip ];
>  
>    patches = [
>      (fetchpatch {

```suggestion
    # Fixed in 62.0
    # https://bugzilla.mozilla.org/show_bug.cgi?id=1415202
    (fetchpatch {
```
