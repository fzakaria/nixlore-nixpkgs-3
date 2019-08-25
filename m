From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch 5.x not starting inside nixos-container
Date: Sun, 25 Aug 2019 12:24:00 +0000
Message-ID: <27788.c524625978@nixpkgs.nixlore.dev>
In-Reply-To: <27788@nixpkgs.nixlore.dev>
References: <27788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27788#issuecomment-524625978
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system `boot.kernel.sysctl = {"vm.max_map_count" = 262144; };` is not enough. After each reboot I need to manually `sudo sysctl -w vm.max_map_count=262144` otherwise it doesn't work.

System: 19.03.173182.96151a48dd6 (Koi)
Nix version: 2.2.2
Nixpkgs version: 19.03.173182.96151a48dd6
Sandboxing enabled: yes
