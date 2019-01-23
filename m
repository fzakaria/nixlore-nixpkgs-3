From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-universal-prefetch: init at 0.2.0
Date: Wed, 23 Jan 2019 18:40:39 +0000
Message-ID: <53436.c456918150@nixpkgs.nixlore.dev>
In-Reply-To: <53436@nixpkgs.nixlore.dev>
References: <53436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53436#issuecomment-456918150
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though, to be honest, it is not true:

> Additionally, I ate my own dogfood when making this PR, and did not TOFU the hash, but instead ran:

This prefetcher is TOFU, but hidden from eyes. What would be extra awesome, if in next iteration:
- some support for **checking** TLS certificates is added to nixpkgs (I can think of a configuration parameter, which when passed to nixpkgs makes `fetch*` check certificates). Requested by @7c6f434c 
- this prefetcher then applies that config by default when prefetching things. When certificates check fail, it should fail as well and point to MITM attack page in docs
- then rename this to `nix-prefetch`
- autocomplete!

Then we can make this an "officially blessed" prefetcher and mention in docs.
