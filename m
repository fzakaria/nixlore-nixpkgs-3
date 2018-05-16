From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMD or related packages are broken on NixOS 18.09
Date: Wed, 16 May 2018 16:44:32 +0000
Message-ID: <40461.c389587209@nixpkgs.nixlore.dev>
In-Reply-To: <40461@nixpkgs.nixlore.dev>
References: <40461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40461#issuecomment-389587209
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem of the log will be fixed with https://github.com/NixOS/nixpkgs/pull/40228.
But as can be seen in that PR there are two more problems.

The first is no problem as long as nix 2.0.2 is used. See https://github.com/NixOS/nix/issues/2155#issuecomment-389191846
This issue is independent of the branch to be built.

The second is branch dependent and is only happening on master and not on stable. The problem was the update of binutils to version 2.30. See https://github.com/NixOS/nixpkgs/issues/40397 for details.
