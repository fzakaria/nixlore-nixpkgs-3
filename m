From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 28 Jun 2017 22:20:30 +0000
Message-ID: <25600.rc124671470@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc124670637@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc124670637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124671470
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  pkgname = "nylas-mail";
> +  version = "2.0.32";
> +  subVersion = "fec7941";
> +
> +  src =
> +    if stdenv.system == "x86_64-linux" then
> +      fetchurl {
> +        url = "https://edgehill.s3-us-west-2.amazonaws.com/${version}-${subVersion}/linux-deb/x64/NylasMail.deb";

This is coming [straight from them](https://www.nylas.com/nylas-mail/), not some random person. I tried to build it from source but there is a lot involved. You're welcome to create a package that builds it.
