From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Sat, 24 Dec 2016 20:54:24 +0000
Message-ID: <6221.c269100027@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-269100027
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/21268 I add a libc attribute in all-packages with the libc derivation for the current stage. When cross compiling (`crossDrv`s) this subsumes `libcCross`, and is chosen according to `crossSystem.libc`. I'd like to follow-up and make a `buildPlatform.libc` for choosing the non-cross-compiling one---I prefer that to `stdenv.libc` as I think we are already shoving too much functionality into stdenvs.
