From: "dummy987654321" <dummy987654321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Mon, 10 Jul 2023 09:35:18 +0000
Message-ID: <81460.c1628591358@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1628591358
X-GitHub-Login: dummy987654321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok looked a bit deeper in knot docs and I believe that the current PR cannot handle modules (https://www.knot-dns.cz/docs/latest/html/modules.html).

It seems to me that all modules are parsed by `sec_list_fa "id"`. Thus it can be handled by iterating into `settings` top-level ang extracting the keys that begin by `mod-` .
