From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Wed, 21 Mar 2018 13:46:15 +0000
Message-ID: <32960.rc176085625@nixpkgs.nixlore.dev>
In-Reply-To: <32960.rc176081649@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev> <32960.rc176081649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#discussion_r176085625
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prosody.nix b/nixos/tests/prosody.nix
> @@ -0,0 +1,71 @@
> +import ./make-test.nix {
> +  name = "prosody";
> +
> +  machine = { config, pkgs, ... }: {
> +    services.prosody.enable = true;
> +    environment.systemPackages = let
> +      sendMessage = pkgs.writeScriptBin "send-message" ''
> +        #!{pkgs.python3.interpreter}

Damn, you caught me! I'm working on adding that simple test at this very moment and pushed that commit to test it on another machine / trying it with the borg build bot. I hoped to be finished before you'd take a look. :wink:
