From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: make daemon.conf configurable
Date: Sun, 04 Dec 2016 20:12:27 +0000
Message-ID: <20888.rc90784918@nixpkgs.nixlore.dev>
In-Reply-To: <20888.patch.459afcd0dee8@nixpkgs.nixlore.dev>
References: <20888@nixpkgs.nixlore.dev> <20888.patch.459afcd0dee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20888#discussion_r90784918
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -204,10 +236,17 @@ in {
> [...]
> -        target = "asound.conf";
> -        source = alsaConf;
> -      };
> +      environment.etc = [
> +        {
> +          target = "asound.conf";
> +          source = alsaConf;
> +        }

```nix
{ target = "asound.conf";
  source = alsaConf; }
```
