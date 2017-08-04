From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Fri, 04 Aug 2017 21:55:08 +0000
Message-ID: <26805.c320361778@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-320361778
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis the `build->target` thing I was talking about on IRC actually has real-world consequences, and probably explains why I (and @expipiplus1) been having issues cross*-building* compilers (build != host == target). As long as we disallow Canadian crosses (build != host != target), we keep the linearity of bootstrapping phases, but some more trickery will be needed.

Working through and implementing the new design would be an excellent thing to collaborate on :).
