From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasht: init at v2.3.0
Date: Wed, 20 Feb 2019 22:09:49 +0000
Message-ID: <56099.c465775065@nixpkgs.nixlore.dev>
In-Reply-To: <56099@nixpkgs.nixlore.dev>
References: <56099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56099#issuecomment-465775065
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more nitpicks:
* add `coreutils, sed` and so on to `deps` so that `dasht` can work in an empty PATH
* move postInstall to installPhase, but keep `runHook postInstall` and add a `runHook preInstall`. The hooks are designed for easy overridability.
* maybe consider adding yourself to maintainers, given https://github.com/NixOS/nixpkgs/pull/56101
* please fix the ofborg failure
