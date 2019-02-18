From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Mon, 18 Feb 2019 01:44:00 +0000
Message-ID: <55936.rc257537915@nixpkgs.nixlore.dev>
In-Reply-To: <55936.patch.085751b63b4a@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev> <55936.patch.085751b63b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#discussion_r257537915
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -0,0 +1,219 @@
> [...]
> +    let
> +      os = val:
> +        lib.optionalString (val != null) "${val}";
> +      os' = prefixx: val:
> +        lib.optionalString (val != null) (prefixx + "${val}");
> +    in
> +      "-s ${opt.type}://" + os opt.host + os opt.location + "?" + os' "name=" name
> +        + os' "&codec=" opt.codec + (os' "&sampleFormat=" opt.sampleFormat);

Unnecessary parens here
