From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MailPOP3Client: init at 2.19
Date: Tue, 16 Jan 2018 19:48:15 +0000
Message-ID: <33941.c358082807@nixpkgs.nixlore.dev>
In-Reply-To: <33941@nixpkgs.nixlore.dev>
References: <33941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33941#issuecomment-358082807
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's best to use the `nix-generate-from-cpan` tool to generate Perl packages:

```console
$ nix-generate-from-cpan Mail::POP3Client
…
===
  MailPOP3Client = buildPerlPackage rec {
    name = "Mail-POP3Client-2.19";
    src = fetchurl {
      url = "mirror://cpan/authors/id/S/SD/SDOWD/${name}.tar.gz";
      sha256 = "1142d6247a93cb86b23ed8835553bb2d227ff8213ee2743e4155bb93f47acb59";
    };
    meta = {
      description = "Perl 5 module to talk to a POP3 (RFC1939) server";
      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
    };
  };
```

Please switch the PR to use this package definition instead and I'll merge.
