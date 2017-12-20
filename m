From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drake-factual: init at 1.0.3
Date: Wed, 20 Dec 2017 00:49:33 +0000
Message-ID: <32121.c352931714@nixpkgs.nixlore.dev>
In-Reply-To: <32121@nixpkgs.nixlore.dev>
References: <32121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32121#issuecomment-352931714
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this won't build inside Nix sandbox. You will need a fixed-output derivation, you can check one of versions of `fetchMaven` (should be renamed to `fetchLeiningen`) that handles Leiningen dependency fetches:

https://github.com/yegortimoshenko/overlay/blob/4bf36bc2bf6f8756eae27e1d3afd31e6aac9dbf5/pkgs/fetchMaven/default.nix
