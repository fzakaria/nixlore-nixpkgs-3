From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove redundant -DCMAKE_BUILD_TYPE=Release flags
Date: Thu, 25 Aug 2016 21:27:16 +0000
Message-ID: <18000.c242546371@nixpkgs.nixlore.dev>
In-Reply-To: <18000@nixpkgs.nixlore.dev>
References: <18000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18000#issuecomment-242546371
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewrk In `pkgs/development/tools/build-managers/cmake/setup-hook.sh`, `-DCMAKE_BUILD_TYPE=Release` is prepended to `cmakeFlags`, since a commit in 2012. AFAIK, this sets the default to `Release` (for derivations with `cmake` as a build input).
