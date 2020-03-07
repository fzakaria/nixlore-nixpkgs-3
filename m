From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-cryptonite does not work on older CPUs
Date: Sat, 07 Mar 2020 00:42:37 +0000
Message-ID: <81915.c596021869@nixpkgs.nixlore.dev>
In-Reply-To: <81915@nixpkgs.nixlore.dev>
References: <81915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81915#issuecomment-596021869
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally like stuff to be as optimal as it can be by default. In this case, despite obvious complications, I think we should stick to building faster binary that works on most machines

EDIT: whoops, realized I wasn't on the cryptonite repo but in nixpkgs. Oh well, question is still there but maybe I should copy in the linked issue.

Can we conditionally disable AES-NI with CPP?

I think @ocheron [here](https://github.com/haskell-crypto/cryptonite/issues/314#issuecomment-594103583) implies we can "remove global cc-options like -mssse3" if the CPU doesn't support them, presumably with CPP?
