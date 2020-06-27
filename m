From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: Make unexpected resolvconf integration separately opt-in
Date: Sat, 27 Jun 2020 19:45:52 +0000
Message-ID: <67598.c650611605@nixpkgs.nixlore.dev>
In-Reply-To: <67598@nixpkgs.nixlore.dev>
References: <67598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67598#issuecomment-650611605
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue: `resolveLocalQueries` enables `networking.resolvconf.useLocalResolver` which prepends `127.0.0.1` to nameserver list. Dnsmasq also sets `networking.nameservers` [here](https://github.com/NixOS/nixpkgs/blob/release-20.03/nixos/modules/services/networking/dnsmasq.nix#L85). Isn't this a duplicate?
