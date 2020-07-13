From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg22: reproducible build
Date: Mon, 13 Jul 2020 14:19:31 +0000
Message-ID: <87908.c657589116@nixpkgs.nixlore.dev>
In-Reply-To: <87908@nixpkgs.nixlore.dev>
References: <87908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87908#issuecomment-657589116
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma Thank you for clarifying. I still have some questions -- please bear with me. :smile: 

As I understand your elaboration, upstream has patched the build such that `SOURCE_DATE_EPOCH` will be respected. You say:

> Based on these observations upstream started to respect SOURCE_DATE_EPOCH, but in our case we would have to extract the desired timestamp first, then keep it in SOURCE_DATE_EPOCH.

This "extracting of the desired timestamp" already happens automatically in the standard builder, through the `_updateSourceDateEpochFromSourceRoot` setup hook in the `postUnpack` phase. This leads me to believe that this PR is no longer necessary, given that our patches do _not_ interfere with that hook, as patching happens later than `postUnpack`. Please correct me if I'm (stil) wrong. :smile: 

Unfortunately, it seems the upstream patch is broken, as it complains that `mkdefsinc: bad date 'OURCE_DATE_EPOCH'` -- which seems like a trivial issue upstream.

If my understanding is correct, then I propose we fix this upstream instead.
