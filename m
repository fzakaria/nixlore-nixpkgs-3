From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 61: uw-imap-2007f: 1 advisory
Date: Fri, 13 Mar 2020 11:18:53 +0000
Message-ID: <55393.c598673608@nixpkgs.nixlore.dev>
In-Reply-To: <55393@nixpkgs.nixlore.dev>
References: <55393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55393#issuecomment-598673608
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP maintains a vendored version of this in their tree.

Here is the potential fix for that bug:
https://git.php.net/?p=php-src.git;a=commitdiff;h=e5bfea64c81ae34816479bb05d17cdffe45adddb;hp=81f23057dc79c320653ffa53f333facc72de4ea2

We could try to apply that patch to your uw-imap version of use the vendored source (for PHP). That leave the question: What do we do with the other consumers? What does hhvm do?
