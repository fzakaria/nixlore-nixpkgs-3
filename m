From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh server secure configuration
Date: Fri, 22 May 2015 11:41:38 +0000
Message-ID: <5809.c104637811@nixpkgs.nixlore.dev>
In-Reply-To: <5809@nixpkgs.nixlore.dev>
References: <5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5809#issuecomment-104637811
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, most of configuration may be too strong. But main part there is server ssh keys. Which now already customized by default to DSA and ECDSA, which is not good. I offer to change it to RSA4096 and ED25519 by default.

> As for the moduli file, I'll make the necessary changes as part of #5870.

Cutting small primes is good. But there still open question for trusting default moduli provided by openssh/distribution/etc. So I think there should be possibility to customize this file too.
