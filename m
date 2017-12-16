From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: bash needs to be in buildInputs
Date: Sat, 16 Dec 2017 23:24:54 +0000
Message-ID: <32616.c352219025@nixpkgs.nixlore.dev>
In-Reply-To: <32616@nixpkgs.nixlore.dev>
References: <32616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32616#issuecomment-352219025
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not how Nix works: the reference to `${bash}/bin/bash` in `customBash` will ensure that the necessary bash will be brought into the store together with bazel, regardless of its presence in `buildInputs`. You can check this with `nix-store -qR $(which bazel)`. If this PR solves some issue for you, please describe it.
