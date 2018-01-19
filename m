From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serviio: init at 1.9
Date: Fri, 19 Jan 2018 17:48:19 +0000
Message-ID: <34053.rc162688062@nixpkgs.nixlore.dev>
In-Reply-To: <34053.patch.53682b90943e@nixpkgs.nixlore.dev>
References: <34053@nixpkgs.nixlore.dev> <34053.patch.53682b90943e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34053#discussion_r162688062
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/serviio/default.nix b/pkgs/servers/serviio/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage = http://serviio.org;
> +    description = "UPnP Media Streaming Server";
> +    longDescription = ''
> +      Serviio is a free media server. It allows you to stream your media files (music, video or images)
> +      to any DLNA-certified renderer device (e.g. a TV set, Bluray player, games console) on your home network.
> +    '';
> +    license = licenses.free;

I don't think this is true. From checking their website I don't see any sources and it seems this is proprietary software.
`licenses.unfree` seems more appropriate.

Their [download page](http://www.serviio.org/download) also states:
> By downloading this software you agree to the terms of the End User Licence Agreement. For commercial licence details look at the Contact page.
