From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systematize the error-prone stdenv bootstrapping dance
Date: Fri, 28 Oct 2016 15:49:33 +0000
Message-ID: <11486.c256956679@nixpkgs.nixlore.dev>
In-Reply-To: <11486@nixpkgs.nixlore.dev>
References: <11486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11486#issuecomment-256956679
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's more than that. It's the full set of bootstrap steps that led to the darwin bootstrap taking 5 or 6 steps and the linux one taking a different number of steps, and so on. It took me a lot of staring at `nix-store -q --graph` output in graphviz to figure out how to get a pure bootstrap, and I don't want myself or anyone else to have to keep doing that when they/we make changes to the stdenv.
