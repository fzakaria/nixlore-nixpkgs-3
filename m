From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Thu, 28 Dec 2017 22:18:17 +0000
Message-ID: <33148.rc159005608@nixpkgs.nixlore.dev>
In-Reply-To: <33148.patch.14018b384e96@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev> <33148.patch.14018b384e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#discussion_r159005608
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/bitscope/packages.nix b/pkgs/applications/science/electronics/bitscope/packages.nix
> @@ -0,0 +1,216 @@
> [...]
> +    name = "${toolName}_${version}";
> +    toolName = "bitscope-console";
> +    version = "1.0.FK29A";
> +  in mkBitscope {
> +    inherit name toolName version;
> +
> +    meta.description = "Communications program designed to make it easy to talk to any model BitScope";
> +    meta.longDescription = "BitScope Console is a communications program designed to make it easy to talk to any model BitScope via any supported communications link (serial, USB, LAN, Internet etc). Use it to interrogate the BitScope Virtual Machine to help write your own software for BitScope. It uses BitScope Link Library to facilitate communication. Note: you don't need the program to talk to most BitScopes, a simple terminal program will do but Console makes connection easier, uses the probe file specification and supports downstream communications to connected port adapters.";

If you use double single-quotes, you can create a multi-line string of this longDescription that wraps at 80 chars.
