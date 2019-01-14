From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make checkInputs native
Date: Mon, 14 Jan 2019 19:44:11 +0000
Message-ID: <53440.c454135971@nixpkgs.nixlore.dev>
In-Reply-To: <53440@nixpkgs.nixlore.dev>
References: <53440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53440#issuecomment-454135971
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Most likely we will need to resplice all of the nativeBuildInputs so that they can run inside the emulator so we still have access to things like gnumake and coreutils inside the emulator.

If there really is a wrapper process, one should not be able to access nativeBuildInputs, if build = host, then we get this for free.
