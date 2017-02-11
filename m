From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Sat, 11 Feb 2017 22:30:14 +0000
Message-ID: <22634.rc100678417@nixpkgs.nixlore.dev>
In-Reply-To: <22634.rc100589473@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev> <22634.rc100589473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#discussion_r100678417
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
> @@ -0,0 +1,56 @@
> [...]
> +  options = {
> +    security.dhparams = mkOption {
> +      description =
> +        ''
> +          Diffie-Hellman parameters to generate.
> +
> +          The value is the size (in bits) of the DH params to generate. The
> +          generated DH params path can be found in `${dir}/[name].pem`

Hmm, I get the issue but can't think of a clean UI to do it. Adding a `.path` requires to move the size to a .size argument (that's OK), but then people could override the `.path` argument… which would not be an issue, if I had any idea of how to make a default value for an argument dependent on the name of its parent (to be able to default to `${dir}/[name].pem`.

Do you have an idea? Or would just putting a `security.dhparamsPath` defaulting to `/var/cache/dhparams` be OK with your use case?
