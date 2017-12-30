From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windows Cross Compilation
Date: Sat, 30 Dec 2017 21:11:39 +0000
Message-ID: <33182.c354568615@nixpkgs.nixlore.dev>
In-Reply-To: <33182@nixpkgs.nixlore.dev>
References: <33182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33182#issuecomment-354568615
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I've traced the root of this: nativeBuildInputs are respected when callPackage is used  as for example in all-packages.nix. However if an expression is put directly (say in all-packages.nix) it does not seem to be respected and all inputs are built for the target architecture
