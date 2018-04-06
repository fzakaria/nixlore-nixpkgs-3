From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Fri, 06 Apr 2018 15:04:35 +0000
Message-ID: <38485.c379281812@nixpkgs.nixlore.dev>
In-Reply-To: <38485@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#issuecomment-379281812
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO a `system` -> `localSystem` rename is unnecessary and creates a lot of pain for the vast majority of NixOS users who don't care about cross-compilation. Also, the name `localSystem` seems suboptimal in a distributed context (e.g. in a NixOps network, it suggests that it's the system type on which NixOps runs, while it's actually the type of the *remote* system).
