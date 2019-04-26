From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: Move cudatoolkit to nativeBuildInputs
Date: Fri, 26 Apr 2019 19:13:57 +0000
Message-ID: <60002.c487169823@nixpkgs.nixlore.dev>
In-Reply-To: <60002@nixpkgs.nixlore.dev>
References: <60002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60002#issuecomment-487169823
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp It sounds like you’ve run into a different problem: the Nix package expects to use the packaged CUDA and cuDNN in `/nix/store`, but you have a local copy installed in `/usr/local/cuda`. Can you provide some more context? Are you using NixOS or something else? Why do you have a `/usr/local/cuda`, and does it work if you remove that? What happens without the patch? What happens with only the first hunk of the patch (i.e. add `cudatoolkit_joined` to `nativeBuildInputs` without removing it from `buildInputs`)?
