From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 30 Oct 2026 15:37:08 +0000
Message-ID: <579760.rc4425430272@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4425430272
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030153708.vrh3bcTcDVRgOt9P42nAoIPsHAZI9JAGs7ZVhY4l2KI@z>

> diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
> @@ -102,7 +182,456 @@ let
> [...]
> +          v =
> +            let
> +              id =
> +                (supportedEval (
> +                  { config, ... }:
> +                  {
> +                    testServices.app.services.worker.identity.user = "worker-aaa";
> +                    testServices.app.services.web.identity.sameUser = config.testServices.app.services.worker;

didn't like https://github.com/DigitalBrewStudios/nixpkgs/pull/1/changes support relative references before as well? have those been omitted, since?
