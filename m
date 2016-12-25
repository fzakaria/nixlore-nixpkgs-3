From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sun, 25 Dec 2016 12:02:46 +0000
Message-ID: <21243.rc93827999@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc93825665@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc93825665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r93827999
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +<para>Overlays are looked for in the following order, the first valid one is
> +considered, and all the rest are ignored:
> +
> +<orderedlist>
> +
> +  <listitem>
> +
> +    <para>As argument of the imported attribute set. When importing Nixpkgs,

I agree.

This would be a terrible experience if one `configuration.nix` is not evaluated the same way across computer depending on the `~/.nixpkgs/overlays` directory content.

I will add the `overlays` argument to `nixos/modules/misc/nixpkgs.nix`.
