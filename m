From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: force-renewing certificates is unreasonably difficult
Date: Wed, 04 Mar 2020 15:22:25 +0000
Message-ID: <81634.c594596170@nixpkgs.nixlore.dev>
In-Reply-To: <81634@nixpkgs.nixlore.dev>
References: <81634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81634#issuecomment-594596170
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would also be a good idea to [check for revocation with OCSP](https://raymii.org/s/articles/OpenSSL_Manually_Verify_a_certificate_against_an_OCSP.html) on the timer and do a force-renewal if so; this would mitigate the impact of future mass revocations in that the certificate would only be invalid for a day or so.
