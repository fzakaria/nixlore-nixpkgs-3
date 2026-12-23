From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich-machine-learning: OpenVINO increases memory usage on aarch64
Date: Wed, 23 Dec 2026 03:16:55 +0000
Message-ID: <605843.c7977622149@nixpkgs.nixlore.dev>
In-Reply-To: <605843@nixpkgs.nixlore.dev>
References: <605843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605843#issuecomment-7977622149
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm under the impression that we can flip off `openvinoSupport` in onnxruntime to fix this. Currently, it's [enabled for all Linux platforms](https://github.com/NixOS/nixpkgs/blob/b229a5adb2ee91a649ef6e64f004ae5887d169f2/pkgs/by-name/on/onnxruntime/package.nix#L28). Does it make sense to make this also conditional on the CPU architecture? (cc @puffnfresh @ck3d)
