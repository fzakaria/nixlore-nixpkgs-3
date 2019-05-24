From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Fri, 24 May 2019 18:17:47 +0000
Message-ID: <57712.rc287467624@nixpkgs.nixlore.dev>
In-Reply-To: <57712.rc287440534@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev> <57712.rc287440534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#discussion_r287467624
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
> @@ -0,0 +1,275 @@
> [...]
> +        ACTION=="add", SUBSYSTEM=="sound", ATTRS{id}!="Loopback", TAG+="systemd", ENV{SYSTEMD_WANTS}="jack.service"
> +      '';
> +
> +      systemd.services.jack = {
> +        description = "JACK Audio Connection Kit";
> +        serviceConfig = {
> +          User = "jackaudio";
> +          ExecStart = "${cfg.jackd.package}/bin/jackd ${concatStringsSep " " cfg.jackd.extraOptions}";

@Infinisil Hmm, this way it generates `ExecStart=/nix/store/inqg0qsbd5z0i8l4515n3h800dm6di82-jack2-1.9.12/bin/jackd '-dalsa' '--device hw:1'` instead of `ExecStart=/nix/store/inqg0qsbd5z0i8l4515n3h800dm6di82-jack2-1.9.12/bin/jackd -dalsa --device hw:1` and so jackd fails to start
