From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Fri, 15 Mar 2019 15:17:00 +0000
Message-ID: <57699.rc266026220@nixpkgs.nixlore.dev>
In-Reply-To: <57699.patch.ef52869ef1e0@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.patch.ef52869ef1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266026220
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/matrix.xml b/nixos/doc/manual/configuration/matrix.xml
> @@ -0,0 +1,183 @@
> [...]
> +   Note that the registration secret ends up in the nix store and therefore is world-readable
> +   by any user on your machine, so it makes sense to only temporarily activate the
> +   <option>registration_shared_secret</option> option until a better solution for NixOS is in place.
> +  </para>
> + </section>
> +
> + <section xml:id="module-services-matrix-riot-web">
> +  <title>Riot Web Client</title>

It might be a good idea to remind the reader that the web client should not be served from the same domain as the homeserver (https://github.com/vector-im/riot-web/blob/fcaf0a5503b28286a260be6482f90335e72c71f7/README.md#important-security-note).
