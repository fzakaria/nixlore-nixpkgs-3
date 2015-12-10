From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: extracting package information from PyPI (WIP)
Date: Thu, 10 Dec 2015 13:59:41 +0000
Message-ID: <11587.c163627011@nixpkgs.nixlore.dev>
In-Reply-To: <11587@nixpkgs.nixlore.dev>
References: <11587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11587#issuecomment-163627011
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh actually i think i need to update the design a bit.

stage0: i use `pip wheel` command to create wheelhouse and run `pip freeze` to create requirements.txt

stage1: requirements.txt is used to get source url and md5 (i was hoping i could also get this in stage0, but without luck for now)

stage2: figure out dependencies between packages in requirements.txt (that is why haveing stage0 is so important)

stage3: generate requirement.nix, requirement_generated.nix and (empty) requirement_overrides.nix (with list of dependencies from stage2 and wheelhouse from stage0) we can generate above files)
