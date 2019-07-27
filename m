From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave packages documentation missing
Date: Sat, 27 Jul 2019 08:56:13 +0000
Message-ID: <65398.c515668263@nixpkgs.nixlore.dev>
In-Reply-To: <65398@nixpkgs.nixlore.dev>
References: <65398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65398#issuecomment-515668263
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest to indeed take a similar approach

- create a store path per package
- use `octave-home/share/octave/site/m/startup/octaverc` similar to how Python uses `sitecustomize.py` to introduce an env var to add to the search path using `addpath`
- composition using a `buildEnv` function that utilizes that env var.
