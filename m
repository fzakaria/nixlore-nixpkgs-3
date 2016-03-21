From: "guaraqe" <guaraqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grive2: init at 0.5.0
Date: Mon, 21 Mar 2016 08:43:27 +0000
Message-ID: <14095.c199178709@nixpkgs.nixlore.dev>
In-Reply-To: <14095@nixpkgs.nixlore.dev>
References: <14095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14095#issuecomment-199178709
X-GitHub-Login: guaraqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I:
- changed to `fetchFromGitHub` and `sha256`
- removed `buildPhase`
- changed the platform to `linux`
- built with sandboxing

I tried to remove either `stdenv` or `binutils` from `buildInputs`, but without binutils it didn't build and without `stdenv` it had runtime problems (I don't know how to explain).
