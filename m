From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 12 Dec 2026 07:47:54 +0000
Message-ID: <388091.c7647575723@nixpkgs.nixlore.dev>
In-Reply-To: <388091@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#issuecomment-7647575723
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212074754.6kHiVA1Nq-_gQRPdd-GNkaRuwAjKcHSFYa59BojciZI@z>

I rechecked:
 - `./result-bin/bin/gnutls-cli -l | grep ML`
 - `knot-resolver_6` validating DNSSEC of `mldsa44.cz` and  `mldsa44.dnstest.dev`
 - PQ-hybrid TLS handsake from above
  ```gnutls-cli --priority="NORMAL:+GROUP-X25519-MLKEM768" cloudflare.com```
   

Overall, the regression risks of this seem low enough when compared to the benefits.  We can keep improving this continuously.
