From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fixed-output derivation produced path XXX instead of the expected hash YYY for fetchFromGithub
Date: Fri, 01 Jun 2018 23:05:39 +0000
Message-ID: <41374.c394031620@nixpkgs.nixlore.dev>
In-Reply-To: <41374@nixpkgs.nixlore.dev>
References: <41374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41374#issuecomment-394031620
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-prefetch-url --unpack https://github.com/nh2/bup/archive/5170c3fde72d45ddcf4e1d657e2788f7b4560831.zip` prints `1c0sv4rqixvinrc7vmdmgm6gf7f9dc7blscp9372v1hcfzg15r0z`. You might have updated `rev` without updating `sha256`, and then either GCed Nix cache or updated Nixpkgs to the version of `fetchFromGithub` that downloads into the `source` directory, which made Nix rebuild the source derivation and find the hash mismatch.
