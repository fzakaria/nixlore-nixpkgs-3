From: "trane" <trane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make scala versions explicit
Date: Wed, 02 Mar 2016 20:20:07 +0000
Message-ID: <13622.c191410511@nixpkgs.nixlore.dev>
In-Reply-To: <13622@nixpkgs.nixlore.dev>
References: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622#issuecomment-191410511
X-GitHub-Login: trane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin you don't rename the file, you create a new file - just like is done in other packages like  Erlang or Haskell.
For example, if `scala-2.11.8` gets released, you create a file `2.11.8.nix` leaving the `2.11.7.nix` where it is. I would have just deleted the references to `scala` and `scala_2_10` and `scala_2_9` since they provide no added value for determinism, but I didn't want to break existing expectations for installed packages.
