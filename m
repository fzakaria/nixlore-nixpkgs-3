From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add manpage
Date: Tue, 07 Nov 2017 13:13:59 +0000
Message-ID: <31344.c342478304@nixpkgs.nixlore.dev>
In-Reply-To: <31344@nixpkgs.nixlore.dev>
References: <31344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31344#issuecomment-342478304
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For stuff like this, we could add some sort of `stdenv.isBootstrapping` flag that is set for all the bootstrap phases but not in the final stdenv (assuming packages don't get propagated through it) and then have `withDoc ? !stdenv.isBootstrapping`. That would conceivably allow us to build more minimal versions of packages during the bootstrap, and skip stuff like this, while still giving end users the bells and whistles they want.
