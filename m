From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notary: init at 0.5.1
Date: Fri, 15 Dec 2017 22:00:24 +0000
Message-ID: <32712.rc157308305@nixpkgs.nixlore.dev>
In-Reply-To: <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev> <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712#discussion_r157308305
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +          Notary aims to make the internet more secure by making it easy for people to publish and verify content. We often rely on TLS to secure our communications with a web server which is inherently flawed, as any compromise of the server enables malicious content to be substituted for the legitimate content.
> +
> +          With Notary, publishers can sign their content offline using keys kept highly secure. Once the publisher is ready to make the content available, they can push their signed trusted collection to a Notary Server.
> +
> +          Consumers, having acquired the publisher's public key through a secure channel, can then communicate with any notary server or (insecure) mirror, relying only on the publisher's key to determine the validity and integrity of the received content.
> +        '';
> +        license = licenses.apache2;

I think you want `asl2` instead of `apache2`.
