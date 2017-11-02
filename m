From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Thu, 02 Nov 2017 18:18:28 +0000
Message-ID: <31137.rc148619225@nixpkgs.nixlore.dev>
In-Reply-To: <31137.rc148611589@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev> <31137.rc148611589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#discussion_r148619225
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/env.js b/pkgs/applications/networking/instant-messengers/rambox/env.js
> @@ -0,0 +1 @@
> +var auth0Cfg={clientID:"y9am0DVawe2tvlA3ucD7OufpJHZZMjsO",domain:"rambox.auth0.com"};

No, not explicitly.

A new client ID requires an account at https://auth0.com/. I could register one on my own but I'm not sure if that's appropriate. Chromium derivation also has API credentials:

https://github.com/NixOS/nixpkgs/blob/e8f1ddcbd1d9bd0f523670cc9e7c0f69ba75c243/pkgs/applications/networking/browsers/chromium/common.nix#L197-L203

Are they registered using a special email address or is it just someone who happens to maintain the derivation?
