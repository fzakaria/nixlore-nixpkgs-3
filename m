From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Tue, 06 Feb 2018 18:12:34 +0000
Message-ID: <34663.rc166393590@nixpkgs.nixlore.dev>
In-Reply-To: <34663.patch.e2bf162f04b8@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev> <34663.patch.e2bf162f04b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#discussion_r166393590
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfuse/default.nix b/pkgs/tools/filesystems/squashfuse/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +let
> +  mkFlag = trueStr: falseStr: cond: name: val: "--"
> +    + (if cond then trueStr else falseStr)
> +    + name
> +    + optionalString (val != null && cond != false) "=${val}";
> +  mkEnable = mkFlag "enable-" "disable-";
> +  mkWith = mkFlag "with-" "--without-";
> +  mkOther = mkFlag "" "" true;

You don’t use these.
