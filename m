From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sat, 09 May 2020 16:21:47 +0000
Message-ID: <87369.rc422515917@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422513366@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422513366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422515917
X-GitHub-Login: SFrijters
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

Oh wow, thanks for catching that. I was staring at that for ages and I didn't see why it failed. Not sure why it worked on my end though.
