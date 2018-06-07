From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Thu, 07 Jun 2018 20:08:03 +0000
Message-ID: <39580.c395548481@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-395548481
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>So if someone builds package with custom options, it get shared through IPFS, as also it's log to the central CI.

I don't know how you could ever trust that IPFS has valid binaries. Without the binary how would you know that the hash in IPFS is correct? It's definitely true we need more builders for Nixpkgs for this to work well - but I think we can improve this without ridiculous costs. We may need to constrain it to a subset of packages for some profiles - things like SDL games should be marked as "broken" when you're headless for example.
