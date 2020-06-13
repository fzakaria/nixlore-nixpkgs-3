From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamgamp.lv2: init at unstable-2020-05-14
Date: Sat, 13 Jun 2020 19:25:14 +0000
Message-ID: <82835.rc439762873@nixpkgs.nixlore.dev>
In-Reply-To: <82835.patch.165201af8a80@nixpkgs.nixlore.dev>
References: <82835@nixpkgs.nixlore.dev> <82835.patch.165201af8a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82835#discussion_r439762873
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tamgamp.lv2/default.nix b/pkgs/applications/audio/tamgamp.lv2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [
> +    zita-resampler lv2
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/sadko4u/tamgamp.lv2;

as per [RFC0045](https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md) URLs should be quoted
