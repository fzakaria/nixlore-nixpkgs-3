From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Mon, 30 Jul 2018 05:06:25 +0000
Message-ID: <43233.c408748096@nixpkgs.nixlore.dev>
In-Reply-To: <43233@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#issuecomment-408748096
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be hard to support this common use case? Here's are the instructions for verifying bitcoin signatures:

> Verify that the checksum of the release file is listed in the checksums
> file using the following command:

    sha256sum --ignore-missing --check SHA256SUMS.asc

> In the output produced by the above command, you can safely ignore any
> warnings and failures, but you must ensure the output lists "OK" after
> the name of the release file you downloaded. For example:

    bitcoin-0.16.2-x86_64-linux-gnu.tar.gz: OK

> Obtain a copy of the release signing key by running the following command:

    gpg --recv-keys 01EA5486DE18A882D4C2684590C8019E36C2E964

> The output of the command above should say that one key was imported,
> updated, has new signatures, or remained unchanged.
> Verify that the checksums file is PGP signed by the release signing key:

    gpg --verify SHA256SUMS.asc
