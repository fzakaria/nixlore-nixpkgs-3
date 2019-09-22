From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Sun, 22 Sep 2019 23:10:31 +0000
Message-ID: <54525.c533927068@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-533927068
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest the `wrapQtApp` approach (generally turning most build-time dependencies into runtime dependencies) seems fundamentally wrong to me. So we end up with `cmake`, `pkgconfig`, `patchelf`, `flex`, `bison` and dozens of `-dev` outputs in the runtime closure just because they happen to have a `/share` subdirectory.

Possibly better approach: only add those packages to `XDG_DATA_DIRS` that are already in the runtime closure.
