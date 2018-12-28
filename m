From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: add patch for CVE-2018-14647
Date: Fri, 28 Dec 2018 11:41:28 +0000
Message-ID: <52996.rc244306305@nixpkgs.nixlore.dev>
In-Reply-To: <52996.rc244278292@nixpkgs.nixlore.dev>
References: <52996@nixpkgs.nixlore.dev> <52996.rc244278292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52996#discussion_r244306305
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -80,6 +80,11 @@ let
>          url = "https://github.com/python/cpython/pull/8985.patch";
>          sha256 = "1c8nq2c9sjqa8ipl62hiandg6a7lzrwwfhi3ky6jd3pxgyalrh97";
>        })
> +      # CVE-2018-14647. See https://bugs.python.org/issue34623
> +      (fetchpatch {
> +        url = "https://github.com/python/cpython/commit/18b20bad75b4ff0486940fba4ec680e96e70f3a2.patch";

That commit only adds the news entry. I've used the commit which includes the fix, it's also referenced in the Debian tracker https://security-tracker.debian.org/tracker/CVE-2018-14647
