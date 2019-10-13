From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Sun, 13 Oct 2019 02:38:36 +0000
Message-ID: <67166.c541379725@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-541379725
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurs to me that I think `buildInputs` vs `nativeBuildInputs` is *supposed* to be the difference between libraries and binaries used in the build, but I don't know if this is used correctly often enough to rely on it. Still, we could try only propagating `buildInputs` upwards and see what happens.
