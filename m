From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change of acme certificate from simp_le to lego breaks workflow
Date: Tue, 07 Apr 2020 05:57:51 +0000
Message-ID: <84409.c610190742@nixpkgs.nixlore.dev>
In-Reply-To: <84409@nixpkgs.nixlore.dev>
References: <84409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84409#issuecomment-610190742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli: It will, but as far as I saw it is already the case in the current state (although I wouldn’t bet on it, it’s the impression I had when upgrading and I don’t see in the code why it would be otherwise)

The problem appears when you try to create different certificates that have the same domain as a common name (CN). Lego will use the CN as a directory name internally in its `.lego` directory. In my case I need multiple for certificates for some common domain for the following use cases:

- I have in nginx both ec384 and rsa2048 certificates, where rsa2048 is a fallback for older clients
- I need a different certificate for xmpp/ejabberd with the same main domain but not all subdomains than my webserver certificate. Additionally this certificate needs different filesystem permissions from my webserver one.
