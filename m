From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Fri, 15 Mar 2019 15:14:00 +0000
Message-ID: <57699.rc266024870@nixpkgs.nixlore.dev>
In-Reply-To: <57699.patch.ef52869ef1e0@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.patch.ef52869ef1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266024870
X-GitHub-Login: pacien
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

Isn't compression already done by the reverse-proxy for clients too?
