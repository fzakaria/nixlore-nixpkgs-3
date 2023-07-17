From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Mon, 17 Jul 2023 10:28:16 +0000
Message-ID: <81460.c1637824064@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1637824064
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the only unresolved question is whether still allow something like `extraConfig`, even if just for the option of using upstream-style YAML file instead of `.settings`?  EDIT: also [stateful config](https://www.knot-dns.cz/docs/latest/html/operation.html#configuration-database
) is possible theoretically (e.g. if you have many thousands of zones).

And possibly, I'm not sure if we could do some improvement around `.keyFiles` or if there's some other practical situation that could break `knotc conf-check`.
