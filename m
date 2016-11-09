From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: call paxctl on nodejs binary if grsec is enabled
Date: Wed, 09 Nov 2016 15:20:47 +0000
Message-ID: <20276.c259439776@nixpkgs.nixlore.dev>
In-Reply-To: <20276@nixpkgs.nixlore.dev>
References: <20276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20276#issuecomment-259439776
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `paxmark` for this. See `paxctl` under https://nixos.org/nixpkgs/manual/#ssec-setup-hooks.

Also note that making this conditional on config.grsecurity implies that a user would not get binary substitutes from upstream.

See also https://github.com/NixOS/nixpkgs/pull/19951
