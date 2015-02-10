From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.nix: better error message for non-paths
Date: Tue, 10 Feb 2015 13:44:26 +0000
Message-ID: <6272.c73700664@nixpkgs.nixlore.dev>
In-Reply-To: <6272@nixpkgs.nixlore.dev>
References: <6272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6272#issuecomment-73700664
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, do we? We already have `types.package` that does allow derivations. My understanding of `types.path` is that it's for non-store paths, such as state directories (e.g. `services.postgresql.dataDir`). It's probably better to extend `types.package` to support store paths (strings) in addition to derivations.
