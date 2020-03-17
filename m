From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [ZHF] kicad: don't build versions with 3d on Hydra
Date: Tue, 17 Mar 2020 08:50:06 +0000
Message-ID: <82760.c599951079@nixpkgs.nixlore.dev>
In-Reply-To: <82760@nixpkgs.nixlore.dev>
References: <82760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82760#issuecomment-599951079
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl unfortunately this won't fix the `kicad-unstable` failure since there is no `kicad-unstable-small` (just adding that doesn't seem like a neat solution...)
and that will result in `kicad` getting marked as broken since it's all 1 package
unless `meta.broken = ( ! stable );` is used, but i'd rather save that as a last resort...
