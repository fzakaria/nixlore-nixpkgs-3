From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Sun, 29 Mar 2020 16:34:40 +0000
Message-ID: <83241.c605663515@nixpkgs.nixlore.dev>
In-Reply-To: <83241@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#issuecomment-605663515
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Now did that, and found 2 bugs in the function while doing so :D

- One bug was that I used a regex like "[^+-.]", thinking it would mean `exclude any of "+", "-" and "."`, but really it meant `exclude the ascii range from "+" to "."`. So now I moved the "-" to the end of the brackets, so it's interpreted not as a range.
- The other bug was regarding the derivation length: Nix also counts the ".drv" as being part of the name, so the name itself needs to be trimmed to 207 instead of 211 characters

@Profpatsch Also applied your suggestion
