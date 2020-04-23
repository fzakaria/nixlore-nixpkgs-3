From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/lego causes account rate limits
Date: Thu, 23 Apr 2020 13:12:15 +0000
Message-ID: <85861.c618395181@nixpkgs.nixlore.dev>
In-Reply-To: <85861@nixpkgs.nixlore.dev>
References: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861#issuecomment-618395181
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all certificates to be re-created (which is not nice, since the old certificates would still work)

Point one is not a bug. It's explicitly mentioned in the release notes as an unavoidable tradeoff.

>  Certificates will be regenerated on activation, no account or certificate will be migrated from simp-le. In particular private keys will not be preserved. However, the credentials for simp-le are preserved and thus it is possible to roll back to previous versions without breaking certificate generation. Note also that in contrary to simp-le a new private key is recreated at each renewal by default, which can have consequences if you embed your public key in apps.
