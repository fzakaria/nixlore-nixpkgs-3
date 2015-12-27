From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: editable installation mode for multiple packages
Date: Sun, 27 Dec 2015 22:18:37 +0000
Message-ID: <11957.c167444891@nixpkgs.nixlore.dev>
In-Reply-To: <11957@nixpkgs.nixlore.dev>
References: <11957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11957#issuecomment-167444891
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the motivation, but don't understand the proposed implementation. The Nix store is conceptually immutable, and both `buildEnv` and `buildPythonPackage` produce outputs in the Nix store.  As soon as you start talking about mutable values, you get into the hairy notion of identity, which I don't think we have a good answer for.
