From: "atanasi" <atanasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-managed mutable state?
Date: Mon, 27 Aug 2018 09:48:08 +0000
Message-ID: <7420.c416174905@nixpkgs.nixlore.dev>
In-Reply-To: <7420@nixpkgs.nixlore.dev>
References: <7420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7420#issuecomment-416174905
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple solution for a package-specific state directory is making a subdirectory under `/var/lib/nixstate`, for example. The subdirectory would have the same name as the package directory under `/nix/store`. The garbage collection of the state directory could be done by checking if the corresponding store path is valid, and if it is not valid, the state directory can be removed.
