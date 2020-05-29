From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Fri, 29 May 2020 15:30:53 +0000
Message-ID: <88946.c636037236@nixpkgs.nixlore.dev>
In-Reply-To: <88946@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#issuecomment-636037236
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to note that merging linux config is non trivial (even with the merge scripts), hopefully it can be solved outside of nix (SAT solvers are WIP). It is also why I proposed https://github.com/NixOS/nixpkgs/pull/69013 . I think it's ok to have a merge strategy except:
- it is not properly documented yet.
- we should definitely add a mkDefault to common-config and at least have the hardened version generate a faithful config.
