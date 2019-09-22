From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 14:05:46 +0000
Message-ID: <69175.rc326902991@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc326878945@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc326878945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326902991
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "lokinet";
> +  version = "0.5.2";
> +
> +  bootstrap = fetchurl {
> +    url = "https://seed.lokinet.org/bootstrap.signed";
> +    sha256 = "1bsgs4r42fkfjk6wh60ml330h73rfgqdr623l3wcg983znlyzf6c";

https://github.com/loki-project/loki-network#running-on-linux
I'm not really sure, but from what I can see, it seems like it should be updated frequently.
Perhaps I should just call `lokinet-bootstrap` on each service start like before.
