From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tor: add tor hidden service options
Date: Fri, 11 Aug 2017 15:16:02 +0000
Message-ID: <28081.rc132711385@nixpkgs.nixlore.dev>
In-Reply-To: <28081.patch.7e99abb95922@nixpkgs.nixlore.dev>
References: <28081@nixpkgs.nixlore.dev> <28081.patch.7e99abb95922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28081#discussion_r132711385
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -314,6 +328,69 @@ in
> [...]
> +          "/path/to/hidden/service/dir/" = {
> +            hiddenServicePorts = [ { virtualPort = 80; } ];
> +          };
> +        };
> +        description = ''
> +          Configure hidden services.
> +
> +          Please consult the tor manual (<literal>man tor</literal>) for a more

This is rendered with docbook, so for referencing manpages you could use:

    <citerefentry><refentrytitle>tor</refentrytitle><manvolnum>1</manvolnum></citerefentry>
