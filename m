From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build during evaluation
Date: Wed, 29 Nov 2017 17:11:04 +0000
Message-ID: <29774.c347929366@nixpkgs.nixlore.dev>
In-Reply-To: <29774@nixpkgs.nixlore.dev>
References: <29774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29774#issuecomment-347929366
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging` doesn't show these because most of them are coming from NixOS modules and/or tests, e.g.:  https://github.com/NixOS/nixpkgs/commit/dc5cd7800a004b9c58d0cdd5482d6980e3e47205 and https://github.com/NixOS/nixpkgs/commit/cb008da16755d1de08e930461eb8be742a3daabf.

Those ones showed up while trying to evaluate `trunk-combined` on aarch64, which fails because apparently the Hydra evaluator can't connect to the aarch64 build slave, only the Hydra queue runner can.
