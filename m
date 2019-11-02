From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.23-Hotfix-2 -> 1.24-Hotfix1
Date: Sat, 02 Nov 2019 12:57:25 +0000
Message-ID: <72409.r310769711@nixpkgs.nixlore.dev>
In-Reply-To: <72409@nixpkgs.nixlore.dev>
References: <72409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72409#pullrequestreview-310769711
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs on my end (nixos).
The ofBorg's aarch64 failure is a regression though. Fortunately it's already been [investigated and fixed](https://github.com/veracrypt/VeraCrypt/issues/529) upstream.
We just need to `fetchpatch` this:
https://github.com/veracrypt/VeraCrypt/commit/afe6b2f45b15393026a1159e5f3d165ac7d0b94a.patch
