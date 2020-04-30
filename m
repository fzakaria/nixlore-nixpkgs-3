From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: make module defaults comply with XEP-0423
Date: Thu, 30 Apr 2020 18:42:45 +0000
Message-ID: <86067.rc418214747@nixpkgs.nixlore.dev>
In-Reply-To: <86067.rc415650319@nixpkgs.nixlore.dev>
References: <86067@nixpkgs.nixlore.dev> <86067.rc415650319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86067#discussion_r418214747
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -387,6 +626,27 @@ in
> [...]
> +        description = ''
> +          Configures the Prosody builtin HTTP server to handle user uploads.
> +        '';
> +        type = types.nullOr (types.submodule uploadHttpOpts);
> +        default = null;
> +        example = {
> +          domain = "uploads.my-xmpp-example-host.org";
> +          httpsCertificate = "/etc/letsencrypt/uploads.my-xmpp-example-host.org/cert.pem";

Ah! Good catch!

This example input was a WIP residue. 

When I started writing this PR, I first thought about using a TLS certificate per module (ie. one for the main VHost, one for the MUC, one for the HTTP upload server). Provided everything is then deployed on the same machine, it does not make any sense. I then decided to leverage the LE `extraDomains` feature to provide a multi domain single certificate, making this `httpsCertificate` option useless, hence removed.
