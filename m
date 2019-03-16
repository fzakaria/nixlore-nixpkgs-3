From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Sat, 16 Mar 2019 12:06:34 +0000
Message-ID: <57699.rc266199140@nixpkgs.nixlore.dev>
In-Reply-To: <57699.rc266024870@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.rc266024870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266199140
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/matrix.xml b/nixos/doc/manual/configuration/matrix.xml
> @@ -0,0 +1,183 @@
> [...]
> +          {
> +            port = 8008;
> +            bind_address = "::1";
> +            type = "http";
> +            tls = false;
> +            x_forwarded = true;
> +            resources = [
> +              { names = ["client"]; compress = true; }

With `recommendedGzipSettings`, that is indeed the case, thanks. :+1: Did not put enough research in it.

Combined the lines to a single one and noted that `recommendedGzipSettings` is required as well.
