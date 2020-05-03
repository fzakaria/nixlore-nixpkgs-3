From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add MUC extraConfig + fixes
Date: Sun, 03 May 2020 22:06:26 +0000
Message-ID: <86649.rc419167219@nixpkgs.nixlore.dev>
In-Reply-To: <86649.patch.96146a947678@nixpkgs.nixlore.dev>
References: <86649@nixpkgs.nixlore.dev> <86649.patch.96146a947678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86649#discussion_r419167219
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xmpp/prosody-mysql.nix b/nixos/tests/xmpp/prosody-mysql.nix
> @@ -6,6 +6,11 @@ import ../make-test-python.nix {
>        environment.systemPackages = [
>          (pkgs.callPackage ./xmpp-sendmessage.nix { connectTo = nodes.server.config.networking.primaryIPAddress; })
>        ];
> +      networking.extraHosts = ''
> +        ${nodes.server.config.networking.primaryIPAddress} example.com
> +        ${nodes.server.config.networking.primaryIPAddress} conference.example.com
> +        ${nodes.server.config.networking.primaryIPAddress} uploads.example.com
> +      '';

The test fixes should be a separate commit
