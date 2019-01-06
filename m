From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make checkInputs native
Date: Sun, 06 Jan 2019 22:07:37 +0000
Message-ID: <53440.c451779440@nixpkgs.nixlore.dev>
In-Reply-To: <53440@nixpkgs.nixlore.dev>
References: <53440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53440#issuecomment-451779440
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we ever get tests to work on cross builds, we are going to need to resplice everything, so the "correct" behavior is to be determined. Defining checkInputs as "a native build input that is only added when doCheck = true" seems reasonable here. Most likely we will need to resplice all of the nativeBuildInputs so that they can run inside the emulator so we still have access to things like ```gnumake``` and ```coreutils``` inside the emulator. Some packages may be smart enough to only run necessary parts in the emulator, but most will require that something like ```${stdenv.hostPlatform.emulator buildPackages} make check``` works.
