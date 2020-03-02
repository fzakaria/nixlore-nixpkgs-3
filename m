From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Mon, 02 Mar 2020 16:26:51 +0000
Message-ID: <81365.rc386500738@nixpkgs.nixlore.dev>
In-Reply-To: <81365.patch.93df15d79ae2@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev> <81365.patch.93df15d79ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#discussion_r386500738
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/https-dns-proxy/default.nix b/pkgs/servers/dns/https-dns-proxy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, curl
> +, libev
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "https_dns_proxy";
> +  # there are no stable releases (yet?)
> +  version = "git-20200301";

We commonly use this scheme:

```suggestion
  version = "unstable-2020-03-01";
```
