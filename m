From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sat, 23 Nov 2019 19:20:13 +0000
Message-ID: <67284.rc349885907@nixpkgs.nixlore.dev>
In-Reply-To: <67284.patch.b3a1808ea287@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.patch.b3a1808ea287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r349885907
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -96,6 +96,7 @@ stdenv.mkDerivation {
>    name = targetPrefix
>      + (if name != "" then name else stdenv.lib.removePrefix targetPrefix "${ccName}-wrapper")
>      + (stdenv.lib.optionalString (cc != null && ccVersion != "") "-${ccVersion}");
> +  version = ccVersion;

On the line above we conditionally append `"-${ccVersion}"` suffix and here you refer to `ccVersion` unconditionally. I wonder what is the use case for cc-wrapper with `cc = null`, depending on what it is we might not want to break it (`ccVersion` tries to evaluate `cc.name`).
