From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Never put `buildInputs` and `propagatedBuildInputs` on the PATH
Date: Mon, 20 Aug 2018 21:36:30 +0000
Message-ID: <28325.c414471451@nixpkgs.nixlore.dev>
In-Reply-To: <28325@nixpkgs.nixlore.dev>
References: <28325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28325#issuecomment-414471451
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ariutta Yes; sorry for no ping. 

Ah! that makes more sense. What you want is @matthewbauer's improved `patchShebangs` (https://github.com/NixOS/nixpkgs/pull/43833), which is do exactly that: patch the shebangs of *installed* things based on `buildInputs` and other run-time deps.
