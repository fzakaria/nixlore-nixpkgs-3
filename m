From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Testing `nixos-rebuild switch`
Date: Sat, 11 Feb 2017 08:43:43 +0000
Message-ID: <20886.c279130460@nixpkgs.nixlore.dev>
In-Reply-To: <20886@nixpkgs.nixlore.dev>
References: <20886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20886#issuecomment-279130460
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more insights on this issue.

1. There exists option `nesting.clone` which actually solves the problem with IP and network devices. It just needs to be nicely integrated into test-runner API
1a. Though I don't like that `nesting.clone` accepts list. `attrsOf nixosSubmodule` would be better, because you can specify name (which can be used as configuration name later). Do you agree, @nbp ?
2. Another very-very useful test is regression testing switch from stable to unstable. For example, simulate situation when user changes a channel from 16.09 to 17.03. This feature strongly relates to reverted https://github.com/NixOS/nixpkgs/pull/11106, I think
