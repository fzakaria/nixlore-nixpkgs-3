From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchdarcs fetches into a fixed build directory
Date: Tue, 13 Sep 2016 08:46:29 +0000
Message-ID: <18528.c246615953@nixpkgs.nixlore.dev>
In-Reply-To: <18528@nixpkgs.nixlore.dev>
References: <18528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18528#issuecomment-246615953
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you copied `sha256` from the other `fetchdarcs` package?

I see the issue can happen if two `fetchdarcs` derivations have the same hash. In that case, they both end up with the same output directory (because they all have the same name, and output is roughly name+hash).
