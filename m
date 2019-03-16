From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Sat, 16 Mar 2019 12:16:07 +0000
Message-ID: <57699.rc266199312@nixpkgs.nixlore.dev>
In-Reply-To: <57699.rc266089039@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.rc266089039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266199312
X-GitHub-Login: florianjacob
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

You're right, I used that in the hope of making the concept of `hostname.domain.org` easier to grasp, but I added a section saying that you can easily move from `myhostname.example.org` to `myotherhost.example.org` by only changing the well-known redirection instead, which hopefully conveys it better.
