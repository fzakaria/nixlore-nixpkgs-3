From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Mon, 04 Nov 2019 09:26:52 +0000
Message-ID: <72597.c549274360@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549274360
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GNOME fix is in https://github.com/NixOS/nixpkgs/commit/1c74b29b05a55f1a66afb595fd5796cb52879aa3

@andrewrk There is an entry in 20.03 release notes:

> GnuPG is now built without support for a graphical passphrase entry by default. Please enable the `gpg-agent` user service via the NixOS option `programs.gnupg.agent.enable`. Note that upstream recommends using `gpg-agent` and will spawn a `gpg-agent` on the first invocation of GnuPG anyway.

You will also need to make sure you are not setting `GNUPGHOME` environment variable, or override the socket path in the `gnupg-agent.socket` accordingly.

-----

Actually, @flokli, this will not work on non-NixOS distros. What do you think about adding dummy `${gnupg}/bin/pinentry` that would try to run `pinentry from path`, falling back to `/run/current-system/sw/bin/pinentry` and `/usr/bin/pinentry`?
