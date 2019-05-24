From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Fri, 24 May 2019 16:48:27 +0000
Message-ID: <57712.rc287438812@nixpkgs.nixlore.dev>
In-Reply-To: <57712.patch.ea82b7f98d2e@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev> <57712.patch.ea82b7f98d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#discussion_r287438812
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
> @@ -0,0 +1,275 @@
> [...]
> +            Specifies startup command line arguments to pass to JACK server.
> +          '';
> +        };
> +
> +        session = mkOption {
> +          type = types.string;
> +          default = ''
> +            ${lib.optionalString bridgeNeeded "${pkgs.a2jmidid}/bin/a2jmidid -e &"}

Set this in the config section like this:
```nix
{
  config = {
    services.jack.jackd.session = ''
      ${lib.optionalString ...}
    '';
  };
}
```

Otherwise this default will get cleared if users set a value themselves
