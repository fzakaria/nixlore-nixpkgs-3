From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: improve keymap tests
Date: Tue, 24 Apr 2018 18:48:46 +0000
Message-ID: <39400.c384040183@nixpkgs.nixlore.dev>
In-Reply-To: <39400@nixpkgs.nixlore.dev>
References: <39400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39400#issuecomment-384040183
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @srhb for catching this.

Strangely, the same test succeeded in the same eval for i686: https://hydra.nixos.org/build/73238415 
Plus I cannot reproduce the above failure (which definitely looks like a deterministic error) on the same git revision. 
The test different derivation hashes on the same commit differ between hydra and my local machine (this seems to be the case for other tests as well, whereas normal packages have identical hashes).
Do we have an impurity in the test framework?  :confused:  
Appreciate any ideas how to analyze this...
