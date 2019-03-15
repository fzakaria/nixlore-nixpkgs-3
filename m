From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Fri, 15 Mar 2019 17:55:21 +0000
Message-ID: <57699.rc266089039@nixpkgs.nixlore.dev>
In-Reply-To: <57699.patch.ef52869ef1e0@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.patch.ef52869ef1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266089039
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/matrix.xml b/nixos/doc/manual/configuration/matrix.xml
> @@ -0,0 +1,183 @@
> [...]
> +      fqdn = let
> +        join = hostName: domain: hostName + optionalString (domain != null) ".${domain}";
> +        in join config.networking.hostName config.networking.domain;
> +
> +    in {
> +      networking = {
> +        hostName = "jellyfish";
> +        domain = "nixos.org";

There is no matrix server for nixos.org; so maybe replace by `myhostname` and `example.org`?
