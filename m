From: "gesturbjarkason" <gesturbjarkason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use avr-gcc
Date: Fri, 12 Oct 2018 18:36:23 +0000
Message-ID: <48205.c429419972@nixpkgs.nixlore.dev>
In-Reply-To: <48205@nixpkgs.nixlore.dev>
References: <48205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48205#issuecomment-429419972
X-GitHub-Login: gesturbjarkason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks for the patch!
`buildCommand` is a shorthand for running a custom command in a `stdenv`  environment, it perfectly fits your use case.
Another nit: Why are you linking the contents of `$avrgcc/lib` and not the lib dir itself?
