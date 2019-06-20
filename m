From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docker-containers: More container options, and tweaks to launch logic
Date: Thu, 20 Jun 2019 15:05:25 +0000
Message-ID: <63241.rc295852732@nixpkgs.nixlore.dev>
In-Reply-To: <63241.patch.4e64f359700e@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev> <63241.patch.4e64f359700e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241#discussion_r295852732
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -24,6 +24,26 @@ let
> [...]
> +            There are also some mount options available
> +            as a third field; please refer to the
> +            <link xlink:href="https://docs.docker.com/engine/reference/commandline/run/#add-host-device-to-container---device">
> +            docker engine documentation</link> for details.
> +          '';
> +          example = literalExample ''
> +            [
> +              "/dev/dvb:/dev/dvb"

nitpick: if you're mapping it to the same location, you don't have to mention the destination path. Might be nice to change this for completeness of documentation.

```suggestion
              "/dev/dvb"
              "/dev/sdc:/dev/xvdc"
```
