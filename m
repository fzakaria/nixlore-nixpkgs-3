From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Tue, 30 Oct 2018 15:45:14 +0000
Message-ID: <44439.rc229363589@nixpkgs.nixlore.dev>
In-Reply-To: <44439.rc229319147@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.rc229319147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r229363589
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/meta.xml b/doc/meta.xml
> @@ -250,6 +250,61 @@ meta.platforms = stdenv.lib.platforms.linux;
> [...]
> +      parameters of derivations. For instance, the OpenSMTPD derivation
> +      includes lines similar to:
> +<programlisting>
> +{ /* ... */, nixosTests }:
> +{
> +  # ...
> +  meta.tests = {
> +    basic-functionality-and-dovecot-integration = nixosTests.opensmtpd;

I still don't like the "UX" of attribute sets here very much, but your argument makes sense. Using `inherit` would at least remove the redundancy.

So as a summary I'm not quite happy but have no better idea.
