From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitkraken: 6.2.1 -> 6.3.0
Date: Fri, 18 Oct 2019 07:56:41 +0000
Message-ID: <71294.c543580755@nixpkgs.nixlore.dev>
In-Reply-To: <71294@nixpkgs.nixlore.dev>
References: <71294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71294#issuecomment-543580755
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dpkg` should be in `nativeBuildInputs` if it is only necessary to unpack deb package at build time.

Also when overriding `installPhase` it should start with `runHook preInstall` and end with `runHook postInstall`
