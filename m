From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python packageOverrides improvements
Date: Sat, 09 May 2020 13:45:14 +0000
Message-ID: <87388.c626178497@nixpkgs.nixlore.dev>
In-Reply-To: <87388@nixpkgs.nixlore.dev>
References: <87388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87388#issuecomment-626178497
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `python3.pkgs: apply packageOverrides recursively`, this is why it is typically also needed to pass `self = python;` if I recall correctly.

Regarding `python3: expose packageOverrides in passthru `, see also https://github.com/NixOS/nixpkgs/pull/67422. Another idea was to offer the contents of `python-packages.nix` as a top-level "overlay" so what you want to do here *could* apply also to the other Python sets.
