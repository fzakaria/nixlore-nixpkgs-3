From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Sun, 05 Aug 2018 06:46:13 +0000
Message-ID: <17886.c410499756@nixpkgs.nixlore.dev>
In-Reply-To: <17886@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-410499756
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After seeing #44423 merged, I decided to revisit this. The main change this time is the introduction of `nixSetupHook` to avoid putting the `mkCmakeFlags` code inside `mkDerivation`, but instead keep it with the `cmake` derivation.
