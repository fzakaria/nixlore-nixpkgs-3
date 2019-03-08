From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] system.requiredKernelConfig: packages contraints
Date: Fri, 08 Mar 2019 08:32:50 +0000
Message-ID: <55755.c470848203@nixpkgs.nixlore.dev>
In-Reply-To: <55755@nixpkgs.nixlore.dev>
References: <55755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55755#issuecomment-470848203
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I just wonder if the idea could make it into nixos (disabled by default as it's hard to automatically build a correct kernel config) ? then I can refine the implementation (which is a copy/paste hack right now).
In a nutshell, if you set `boot.enforceRequiredConfig = true` and add openvswitch to systemPackages, nix adds CONFIG_OPENVSWITCH to the config.
