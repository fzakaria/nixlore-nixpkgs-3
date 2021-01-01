From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Fri, 01 Jan 2021 12:36:48 +0000
Message-ID: <85827.c753311498@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#issuecomment-753311498
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build resholve.resholve

@abathur we probably need `recurseIntoAttrs` on the resholve set for it to be detected by `nix-env -qa` and thus borg and nixpkgs-review, as well as hydra. Or put both resholve and resholvePackage at the top level.
