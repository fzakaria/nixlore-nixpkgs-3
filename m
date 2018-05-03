From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: sign kernel modules; add security.enforceModuleSignature option
Date: Thu, 03 May 2018 21:26:55 +0000
Message-ID: <39286.c386441844@nixpkgs.nixlore.dev>
In-Reply-To: <39286@nixpkgs.nixlore.dev>
References: <39286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39286#issuecomment-386441844
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, the point is he can't dump the key from memory if he's root on a hardened kernel.

I though so too before I tried running

dmsetup table --target crypt --showkey /dev/mapper/device

under a hardened kernel. Apparently, this is by design.

> the TRESOR patch

If it disables the above, then maybe. But AFAIK TRESOR tries to fight cold boot attacks, not compromised root. And, btw, you can't really win against cold boot without encrypted RAM even with TRESOR.

Also note that compromised root can has all your files from all mounted FDE volumes regardless.

To me signed modules seem more of a DRM feature than a security feature.
