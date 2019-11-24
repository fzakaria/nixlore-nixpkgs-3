From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sun, 24 Nov 2019 16:01:20 +0000
Message-ID: <74017.rc349931952@nixpkgs.nixlore.dev>
In-Reply-To: <74017.rc349904473@nixpkgs.nixlore.dev>
References: <74017@nixpkgs.nixlore.dev> <74017.rc349904473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74017#discussion_r349931952
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -96,6 +96,7 @@ stdenv.mkDerivation {
>    name = targetPrefix
>      + (if name != "" then name else stdenv.lib.removePrefix targetPrefix "${ccName}-wrapper")
>      + (stdenv.lib.optionalString (cc != null && ccVersion != "") "-${ccVersion}");
> +  version = ccVersion;

Oh, sorry I missed that part. I agree.
