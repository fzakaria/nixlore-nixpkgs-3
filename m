From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users can't run "nix-collect-garbage -d" any more
Date: Mon, 25 May 2020 22:50:44 +0000
Message-ID: <6244.c633735791@nixpkgs.nixlore.dev>
In-Reply-To: <6244@nixpkgs.nixlore.dev>
References: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244#issuecomment-633735791
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a [PR](https://github.com/NixOS/nixpkgs/pull/76427) base on this [project](https://github.com/countoren/VSCodeEnv) related to this issue. 
This package brings a wrapper over vscode that is built to run in a nix-shell of a project. 
It uses a unique data-dir per project, so everything is compartmentalized.
It gives the ability to:

- set settings (which disable auto-updates).
- declaratively define extensions and mutable extensions(that won't live in the nix store).
