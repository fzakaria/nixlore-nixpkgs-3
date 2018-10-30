From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Tue, 30 Oct 2018 15:02:12 +0000
Message-ID: <44439.rc229344343@nixpkgs.nixlore.dev>
In-Reply-To: <44439.rc229319147@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.rc229319147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r229344343
X-GitHub-Login: Ekleog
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

I had originally implemented this as a list, and @Profpatsch's comment (https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-410447611) made me notice it could be written as an attrset. At the time, it was a good thing, because tests needed to be `import`-ed, and the additional parenthesis in lists are often a source of errors.

Now that the tests are easily accessible from the fixpoint… I don't have any strong sentiment about it. @Profpatsch maybe has?
