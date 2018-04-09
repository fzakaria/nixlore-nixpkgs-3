From: "baroncharlus" <baroncharlus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Mon, 09 Apr 2018 03:13:18 +0000
Message-ID: <38586.rc179978951@nixpkgs.nixlore.dev>
In-Reply-To: <38586.rc179967472@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.rc179967472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179978951
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,196 @@
> [...]
> +      description = "Stubby local DNS resolver";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.stubby}/bin/stubby -C ${confFile}";
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        CapabilitiesBoundingSet = "CAP_NET_BIND_SERVICE";

Yep, `stubby` (and DNS-over-TLS in general, I think) binds by default to 853. It's possible to listen on higher ports, however. I am working on a function in the `let` expression using `lib.splitString` that should allow this capability to be set only when absolutely necessary (i.e., if the listening port is < 1024).
