From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sat, 09 May 2020 16:23:48 +0000
Message-ID: <87369.rc422516158@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422513366@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422513366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422516158
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/urserver/default.nix b/pkgs/servers/urserver/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp -r remotes $out/bin/remotes
> +    cp -r manager $out/bin/manager
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://www.unifiedremote.com/";
> +    description = "The one-and-only remote for your computer";
> +    licence = licences.unfree;

That's because building locally doesn't evaluate `meta`. That's something ofborg does as a part of its evaluations!
