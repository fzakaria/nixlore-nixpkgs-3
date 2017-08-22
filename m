From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: default version 8.4pl6 -> 8.6
Date: Tue, 22 Aug 2017 06:24:02 +0000
Message-ID: <25826.c323931105@nixpkgs.nixlore.dev>
In-Reply-To: <25826@nixpkgs.nixlore.dev>
References: <25826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25826#issuecomment-323931105
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this change, the `coq` derivation cannot be overridden in a way such that the Coq packages use the overridden derivation. E.g., how to get Ssreflect for Coq-8.6 (and not 8.6.1)? how to build the Mathematical Components without depending on csdp? Both effects could be obtained by overriding one of the `coq_8_6` derivation arguments (resp. `version` and `csdp`).

I suggest to revert 5f04a61d4fe8fac31dfb4b1d58f599a1067017c6: this would restore this functionality.
