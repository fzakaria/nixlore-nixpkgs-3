From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Wed, 09 Oct 2019 11:45:04 +0000
Message-ID: <70216.c539964751@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-539964751
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Yeah, I know - I ran `nix-collect-garbage` to get rid of any build in my store, but it still built without any problem. Then, just to be sure, I changed the hash to a hash that is probably wrong, which caused a hash mismatch that suggests that the right hash is the one that was already specified in the file. I've also tried it on one additional NixOS machine and I managed to find a mac to test it on - it builds fine there too. Additionally, the `aarch64-linux` build on hydra works - https://hydra.nixos.org/build/102785354, and it uses the same source. So yeah, I don't really know how to take this any further - someone with access to hydra probably has to look into it.
