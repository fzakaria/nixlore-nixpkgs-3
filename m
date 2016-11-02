From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Stack project setup fails at getProtocolByName
Date: Wed, 02 Nov 2016 16:33:31 +0000
Message-ID: <19526.c257920410@nixpkgs.nixlore.dev>
In-Reply-To: <19526@nixpkgs.nixlore.dev>
References: <19526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19526#issuecomment-257920410
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shell.nix` tries to add a compiled version of the project you're developing into your development environment, i.e. you're compiling the entire project within Nix. Nix builds, however, don't have access to the name server. Thus, your build fails complaining about the absence of `/etc/services`.
