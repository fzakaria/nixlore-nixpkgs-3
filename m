From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 63: jquery-ui-1.11.4: 1 advisory
Date: Sat, 14 Mar 2020 05:43:10 +0000
Message-ID: <57149.c599015055@nixpkgs.nixlore.dev>
In-Reply-To: <57149@nixpkgs.nixlore.dev>
References: <57149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57149#issuecomment-599015055
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My PR was broken. The patch was for the unpacked source, but we use the release minified js as the derivation source.

I didn't find an obvious easy way to build jquery 1.11.4 from source. The simpler options are going to be either ignore this CVE (it's only in the nixos test framework and hard to trigger), or upgrade this derivation to jquery 1.12 (which has some incompatibilities, so I would have to go through the closure and check for problems).

Any opinions about the better options?
