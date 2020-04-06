From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvtm doesn't build for aarch64
Date: Mon, 06 Apr 2020 06:59:24 +0000
Message-ID: <83575.c609601852@nixpkgs.nixlore.dev>
In-Reply-To: <83575@nixpkgs.nixlore.dev>
References: <83575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83575#issuecomment-609601852
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only `nativeBuildInputs` end up on `PATH`, since buildInputs can only run on the host platform (not the build one) — you probably need to put ncurses in both buildInputs and nativeBuildInputs so that you have (1) the library to link against and (2) the tic tool
