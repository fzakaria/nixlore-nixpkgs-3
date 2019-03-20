From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building ISO takes excessive amounts of time+memory
Date: Wed, 20 Mar 2019 21:30:53 +0000
Message-ID: <57984.c475036477@nixpkgs.nixlore.dev>
In-Reply-To: <57984@nixpkgs.nixlore.dev>
References: <57984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57984#issuecomment-475036477
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Instantiation is sufficient to cause this
- Instantiation of `config.system.build.toplevel` has the same effect as `config.system.build.isoImage`
- It also happens with 18.09
- The last line of `-vv` output differs:
  * **nixos-19.03**: `evaluating file '/nix/store/4wngdg5ri4n6950smk3swgxgrzpshqhd-source/lib/systems/platforms.nix'`
  * **nixos-18.09**: `evaluating file '/nix/store/qv6wc1js0fqmjmvkn9qh8xxhx3f43wcm-source/pkgs/tools/filesystems/jfsutils/default.nix'`
