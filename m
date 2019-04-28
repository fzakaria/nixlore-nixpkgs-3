From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sun, 28 Apr 2019 13:58:39 +0000
Message-ID: <59211.r231469215@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#pullrequestreview-231469215
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all I'd like to note that we when using this module, all secrets will be persisted in the Nix store which means that any user on the target machine can read the secrets. I'm not sure what to do about here, IIRC you have to write everything into the YAML file (https://github.com/NixOS/nixpkgs/pull/59211#pullrequestreview-224623657), but I'm not sure.

There may be some workarounds (https://github.com/NixOS/nixpkgs/pull/59211#pullrequestreview-224623657, https://elvishjerricco.github.io/2018/06/24/secure-declarative-key-management.html), but I haven't tried those out yet. I'm not sure if that's even a blocker, as I'm fairly sure that this is not the only module which handles secrets like this ATM and it's a known problem.

Regarding the module itself: I just deployed a pretty minimalistic config with this module to temporarily replace my current mautrix-whatsapp service with this module. A new HS token is generated, the service successfully starts up and is registered in my homeserver, hence :+1:
