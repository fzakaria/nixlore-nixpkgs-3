From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: apply patch to allow import of key updates without user ids
Date: Thu, 27 Feb 2020 17:30:18 +0000
Message-ID: <80266.c592081633@nixpkgs.nixlore.dev>
In-Reply-To: <80266@nixpkgs.nixlore.dev>
References: <80266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80266#issuecomment-592081633
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of those points seem correct, thanks for writing them up :)

> This is needed in order to facilitate a switch to keys.openpgp.org which does not send any user-ids for unverified users.

Correct. This is already the default in Nix since #63952, so even stable. Disclaimer: I maintain keys.openpgp.org.

> I do think I have found the reason why:

The quoted argument is sound in itself, but slightly misses the point. `I am still unconvinced about the use cases for accepting keys without user-id.` - the patch doesn't allow importing keys without user ids per se, nor does it make an argument that this should be possible. It allows importing *updates* for keys that are already known, from key data that carries no user ids.

In a nutshell, a key typically consists of: primary key + subkeys + revocations + user ids. GnuPG checks for this structure on import. There is indeed a good argument not to import keys without user ids, since the user ids (or rather, their self-signatures) carry relevant metadata for the primary key. However, the subkeys and revocations can independently be checked for cryptographic integrity. For a key where a user id is already known, if we see a file that's "primary key + revocation + subkeys", the behavior this patch introduces is to *merge* the revocations and subkeys into the local store.

To put it differently, if you currently hand GnuPG a file with structure "primary key + revocation", the revocation will be ignored, unless there is also a valid user id on the data. Same for subkeys.

I can only speculate why Werner doesn't want to merge this patch. So far I have not seen a sound technical argument against the use case.

> Patch-state in other distributions (19. Feb. 2020)

It's also in GPGTools for macOS, iinm.
