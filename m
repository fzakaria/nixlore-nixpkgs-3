From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/stdenv/generic/setup.sh taints PATH with unexecutable binaries during cross build
Date: Sat, 15 Apr 2017 05:57:58 +0000
Message-ID: <21191.c294274604@nixpkgs.nixlore.dev>
In-Reply-To: <21191@nixpkgs.nixlore.dev>
References: <21191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21191#issuecomment-294274604
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Do you have any idea why crossDrvs were being put in PATH in the first place? Maybe it was for some binary-compatible derivation dependencies like x86_64 using x86?

Or is it just an artifact of the way buildInputs and nativeBuildInputs are being confounded?
