From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: support large files,
Date: Wed, 11 Feb 2015 12:52:23 +0000
Message-ID: <6303.c73876152@nixpkgs.nixlore.dev>
In-Reply-To: <6303@nixpkgs.nixlore.dev>
References: <6303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6303#issuecomment-73876152
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a danger here that if a store path hash is split across two files, Nix's hash scanner won't see it anymore, so the path won't be correctly detected as a dependency of the combined output...
