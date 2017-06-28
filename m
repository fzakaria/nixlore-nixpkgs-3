From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 28 Jun 2017 23:03:35 +0000
Message-ID: <25600.rc124678042@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc124670637@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc124670637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124678042
X-GitHub-Login: 0xABAB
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

In risk management terms, it means that we are broadening the number of people who we need to trust and that's a bad thing in most environments. If I say "random person", that's what I meant. Having said that, I am of course happy that you made the effort to provided more than there was before, so it's an improvement. Your effort has probably made it easier to package it from source now, so thanks for your efforts again.
