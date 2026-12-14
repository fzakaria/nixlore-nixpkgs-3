From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: 2.69.3 -> 2.71.0
Date: Mon, 14 Dec 2026 12:49:38 +0000
Message-ID: <600477.rc4913211646@nixpkgs.nixlore.dev>
In-Reply-To: <600477.patch.4ca82fa261a1@nixpkgs.nixlore.dev>
References: <600477@nixpkgs.nixlore.dev> <600477.patch.4ca82fa261a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600477#discussion_r4913211646
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/use-pyjwt.patch b/pkgs/by-name/py/pyfa/use-pyjwt.patch
> @@ -0,0 +1,60 @@
> [...]
> +             return jwt.decode(
> +                 jwt_token,
> +-                jwk_set,
> +-                algorithms=jwk_set["alg"],
> ++                PyJWK(jwk_set, algorithm="RS256"),
> ++                algorithms=["RS256"],
> +                 issuer=[self.server_base.sso, "https://%s" % self.server_base.sso],
> +                 # ignore "aud" claim: https://tweetfleet.slack.com/archives/C30KX8UUX/p1648495011905969

i'm not sure i understand why this comment here with a link for private content.
