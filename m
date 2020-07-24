From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Fri, 24 Jul 2020 17:02:26 +0000
Message-ID: <48462.c663637406@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-663637406
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose that the `buildLayeredImage` tool have one or two extra parameters that control grouping of several packages at once per layer. Thus, in a 178-package image, instead of having 98 layers each with one package, then one huge layer with 79 packages, we'd have 80 layers with 2 packages each, then 18 layers with one package each. Ideally the "last / top" packages explicitly requested by the programmer, that are presumably most subject to change, would be among the single-package-per-layer ones, or fewer-packages-per-layer ones.
