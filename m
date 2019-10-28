From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: Add darwin support
Date: Mon, 28 Oct 2019 20:01:12 +0000
Message-ID: <71318.c547120747@nixpkgs.nixlore.dev>
In-Reply-To: <71318@nixpkgs.nixlore.dev>
References: <71318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71318#issuecomment-547120747
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I am not sure about the `propagatedBuildInputs` change.

Me neither. My understanding is that every build time dependency should go into `buildInputs`and every runtime dependency into `propagatedBuildInputs`. So you are probably right and every library should stay in the `propagatedBuildInputs`.
> Someone more experienced on Nix than me may be able to help more on this part.

Exactly. Maybe @FRidh knows more?

> Last, did you also test `openconnect_openssl` on darwin ? On linux it requires an addtional lib (libp11)

Yes I tested it and it builds successfully. Openssl does not require libp11. Only pkcs11 requires libp11 support if using openssl. So without libp11 -> no pkcs11 support using openssl. With libp11 -> pkcs11 support using openssl.
