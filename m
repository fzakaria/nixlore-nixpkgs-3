From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Tue, 30 Oct 2018 15:33:11 +0000
Message-ID: <44439.rc229358304@nixpkgs.nixlore.dev>
In-Reply-To: <44439.rc229319147@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.rc229319147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r229358304
X-GitHub-Login: Profpatsch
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

A list is kinda hard to work with, it can only be mapped over and replaced by an other list. There is no (sane) way to reference single elements in it. So if there should ever be the need to work with one of these tests especially (e.g. for overriding or removing it), you don’t have a good reference to work with (and no, the test’s name attribute is not a good reference).

Same problem with `environment.systemPackages` for example.
