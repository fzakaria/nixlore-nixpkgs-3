From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: upgrade to 0.104.1, add support for zwave/zha adapters, add various python modules for components
Date: Sun, 19 Jan 2020 07:44:27 +0000
Message-ID: <77883.rc368272936@nixpkgs.nixlore.dev>
In-Reply-To: <77883.patch.25882431c2fc@nixpkgs.nixlore.dev>
References: <77883@nixpkgs.nixlore.dev> <77883.patch.25882431c2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77883#discussion_r368272936
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -85,7 +82,7 @@ in with py.pkgs; buildPythonApplication rec {
>      owner = "home-assistant";
>      repo = "home-assistant";
>      rev = version;
> -    sha256 = "1492q4icyhvz30fw5ysrwlnsls4iy5pv62ay3vq1ygcfnlapkqhl";
> +    sha256 = "139pfcnnhi9hr6y3fyd2qaf7cmiili5alqwm4i9gpx6lwxibvyiz";

```
hash mismatch in fixed-output derivation '/nix/store/q38aa7n70ci5sy5c6nv6fvszs5ss2mqj-source':
  wanted: sha256:139pfcnnhi9hr6y3fyd2qaf7cmiili5alqwm4i9gpx6lwxibvyiz
  got:    sha256:0hgf8sc6isaaxx4jbm65pl16v4qnw4wff9rw5rzd2a4dza0qr2lr
cannot build derivation '/nix/store/x33a930rbfins9dkazzh17jvi0q9m610-homeassistant-0.104.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x33a930rbfins9dkazzh17jvi0q9m610-homeassistant-0.104.1.drv' failed
```
```suggestion
    sha256 = "0hgf8sc6isaaxx4jbm65pl16v4qnw4wff9rw5rzd2a4dza0qr2lr";
```
