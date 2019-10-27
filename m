From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg-pkcs11-scd: init at 0.9.2
Date: Sun, 27 Oct 2019 10:48:06 +0000
Message-ID: <71266.c546682692@nixpkgs.nixlore.dev>
In-Reply-To: <71266@nixpkgs.nixlore.dev>
References: <71266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71266#issuecomment-546682692
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this just by coincidence, as I've packaged the `gnupg-pkcs11-scd` myself a few weeks back and wanted to create the PR at NixCon. :)
The good thing: I came up with pretty much an identical package definition, and can confirm that it works!
I'm working on TPM support currently, so I'll just test this package with my `tpm2-pkcs11` in a few hours.

Btw: I think that the amount of manual configuration is actually just fine. I prefer to not mess with a user's GnuPG configuration, and IMHO without any change it should *always* use the standard `scdaemon`, as that's the expected behavior. You'll want to configure it manually anyways.
