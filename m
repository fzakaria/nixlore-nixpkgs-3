From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Tue, 30 Oct 2018 14:05:23 +0000
Message-ID: <44439.rc229319147@nixpkgs.nixlore.dev>
In-Reply-To: <44439.patch.02e1f00ffdd0@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.patch.02e1f00ffdd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r229319147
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

Not sure if this has been discussed before (can't find it with a quick skim), but is there a reason to make this a set instead of a simple list? I feel like having to give every test a new name only reduces redundancy. If there is additional information (like what exactly is tested in this case), maybe renaming the original test or a comment would be better?
