From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sun, 24 Nov 2019 06:01:28 +0000
Message-ID: <74017.rc349904473@nixpkgs.nixlore.dev>
In-Reply-To: <74017.patch.b3a1808ea287@nixpkgs.nixlore.dev>
References: <74017@nixpkgs.nixlore.dev> <74017.patch.b3a1808ea287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74017#discussion_r349904473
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

My https://github.com/NixOS/nixpkgs/pull/67284#discussion_r349885907 was never addressed. If we are really going to break the case when `cc == null`, we might as well change this to provide `pname`.
