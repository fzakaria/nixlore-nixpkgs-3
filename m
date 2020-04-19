From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introducing services.acme.email encourages setups which potentially leak security information
Date: Sun, 19 Apr 2020 18:14:06 +0000
Message-ID: <85534.c616199153@nixpkgs.nixlore.dev>
In-Reply-To: <85534@nixpkgs.nixlore.dev>
References: <85534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85534#issuecomment-616199153
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is much of a nixpkgs problem TBH - Configuring an email and asking to accept the TOS, has been required by Letsencrypt for some time by almost all clients, we are now consistent with that too.

If NixOS's ACME integration required the email from the beginning, it would be just the same issue (or non-issue) like everyone face. However, introducing this requirement when upgrading an already working system is a bit different, like I described before.

> I (really) hope you can do any sort of actions (revocations, renewals) by just acessing the underlying mailbox.

I don't quite understand you here. Maybe you intended to write "can not do" instead of "can do"?

> The list of domains really isn't a security issue. If someone looks at the certificate for my domain, they can read all the domains it is associated with. It's public information.

Rather, I was thinking about disclosure of information about certificates' (non-)renewal. However, since LetsEncrypt sends data to certificate logs (https://www.certificate-transparency.org/how-ct-works), anyone can just grab this information anyway.

> There is an explicit statement in the email that would infer that you can't do anything certificate-oriented with this email address:
> On top of this, Let's Encrypt specify on their site that there is only one use for the email address:

Well, from what I see, that's not true. https://certbot.eff.org/docs/using.html says:

```
  --register-unsafely-without-email
                        Specifying this flag enables registering an account
                        with no email address. This is strongly discouraged,
                        because in the event of key loss or account compromise
                        you will irrevocably lose access to your account. You
                        will also be unable to receive notice about impending
                        expiration or revocation of your certificates. Updates
                        to the Subscriber Agreement will still affect you, and
                        will be effective 14 days after posting an update to
                        the web site. (default: False)
  -m EMAIL, --email EMAIL
                        Email used for registration and recovery contact. Use
                        comma to register multiple emails, ex:
                        u1@example.com,u2@example.com. (default: Ask).
```

This does imply that access to the email is supposed to provide some ability to do "recovery", and absence of email means "losing access to your account" (which in turn implies that presence of email gives some kind of access to the account).
