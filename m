From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot depend on pytorch + CUDA in sandboxed build
Date: Tue, 16 Apr 2019 11:37:26 +0000
Message-ID: <51671.c483623545@nixpkgs.nixlore.dev>
In-Reply-To: <51671@nixpkgs.nixlore.dev>
References: <51671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51671#issuecomment-483623545
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Souldn't `LD_LIBRARY_PATH` be clobbered during the build anyway? Which is where the problem seems to be, since the error is `Torch not compiled with CUDA enabled` - not an issue finding CUDA at runtime.
