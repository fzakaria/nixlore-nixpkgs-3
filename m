From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: make module defaults comply with XEP-0423
Date: Mon, 27 Apr 2020 09:19:27 +0000
Message-ID: <86067.rc415650319@nixpkgs.nixlore.dev>
In-Reply-To: <86067.patch.f5b1e6bc215b@nixpkgs.nixlore.dev>
References: <86067@nixpkgs.nixlore.dev> <86067.patch.f5b1e6bc215b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86067#discussion_r415650319
X-GitHub-Login: flokli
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

shouldn't this be `/var/lib/acme/uploads.my-xmpp-example-host.org/cert.pem`?
