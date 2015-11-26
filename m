From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Thu, 26 Nov 2015 16:29:17 +0000
Message-ID: <11279.c159954613@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-159954613
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix already has the remote build hook, why do we need --build-host?

The main problem with the remote build hook is doing remote deployments unnecessarily transfers built store paths back and forth to the client machine. ("[starbucks-mode](https://github.com/zalora/upcast#remote-builds)")
