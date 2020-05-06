From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code: MS
Date: Wed, 06 May 2020 20:46:38 +0000
Message-ID: <87064.c624882212@nixpkgs.nixlore.dev>
In-Reply-To: <87064@nixpkgs.nixlore.dev>
References: <87064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87064#issuecomment-624882212
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d'oh, I forgot about that. That made it run, and then I had to set `DOTNET_ROOT` to the path of `dotnetCorePackages.netcore_3_1`.

:thinking: since these packages update often, it's a bit of a drag to manage them through nix. How would I go about wrapping vscode so it fixes binaries automatically?

Perhaps a wrapper that provides the dotnet variable and scans the extensions at startup for all binaries and patches them if needed?
