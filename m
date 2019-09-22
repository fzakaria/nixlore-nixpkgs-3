From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 00:44:13 +0000
Message-ID: <69175.rc326878945@nixpkgs.nixlore.dev>
In-Reply-To: <69175.patch.ff4d63002488@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.patch.ff4d63002488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326878945
X-GitHub-Login: aanderse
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

When I tried to build this branch I got this error:
```
hash mismatch in fixed-output derivation '/nix/store/3q8fy5y2hsdqicqi7fh1zn8nnldvd9wy-bootstrap.signed':
  wanted: sha256:1bsgs4r42fkfjk6wh60ml330h73rfgqdr623l3wcg983znlyzf6c
  got:    sha256:1016nqgzhkcqnv8h6qn32lxl98qnkhi59qfi4j9859pkzg8npq70
```

Is this actually required for the `lokinet` executable, or is it something you might consider downloading on application startup in the `systemd` unit? What does this file do/represent?
