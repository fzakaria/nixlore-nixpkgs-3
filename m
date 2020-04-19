From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introducing services.acme.email encourages setups which potentially leak security information
Date: Sun, 19 Apr 2020 11:31:10 +0000
Message-ID: <85534.c616110095@nixpkgs.nixlore.dev>
In-Reply-To: <85534@nixpkgs.nixlore.dev>
References: <85534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85534#issuecomment-616110095
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having received a few expiry emails from Lets Encrypt already, I went back to check them for data that could be used to take malicious actions against the cert owner.

The list of domains really isn't a security issue. If someone looks at the certificate for my domain, they can read all the domains it is associated with. It's public information.

Beyond the list of domains, there is the ability to unsubscribe from the list. Given that if the certificate owner has used a dummy address (or one that exists but does not belong to them), I don't see a security issue with this at all.

There is an explicit statement in the email that would infer that you can't do anything certificate-oriented with this email address:
```
Unfortunately, we can't provide support by email.
```
On top of this, Let's Encrypt specify [on their site](https://letsencrypt.org/docs/expiration-emails/#subscribing) that there is only one use for the email address:
```
If you provide an email address to Let’s Encrypt when you create your account, we’ll automatically send you expiry notices when your certificate is coming up for renewal
```
This issue would imply that a person exists that 1) Wants to keep their cert domains list private, and 2) Used a dummy address in their configuration. I feel that such a person is practically non existent, and there's not much we could do in Nix about them either.
