From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Tue, 17 Sep 2019 17:47:14 +0000
Message-ID: <57036.rc325301855@nixpkgs.nixlore.dev>
In-Reply-To: <57036.rc324518371@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.rc324518371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r325301855
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/minidlna.nix b/nixos/tests/minidlna.nix
> @@ -0,0 +1,39 @@
> [...]
> +  name = "minidlna";
> +
> +  nodes = {
> +    server =
> +      { ... }:
> +      {
> +        imports = [ ../modules/profiles/minimal.nix ];
> +        networking.firewall.allowedTCPPorts = [ 8200 ];

Ok, fair enough. (Although it wouldn't be behavioural change since openFirewall options (should) default to false in nixpgks.)
