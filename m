From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot after "openssl: 1.0.1t -> 1.0.1u, 1.0.2h -> 1.0.2i, 1.1.0 -> 1.1.0a"
Date: Mon, 26 Sep 2016 05:25:10 +0000
Message-ID: <18939.c249481880@nixpkgs.nixlore.dev>
In-Reply-To: <18939@nixpkgs.nixlore.dev>
References: <18939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18939#issuecomment-249481880
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this an issue only with 16.09? its possible that cryptography silently fails to use openssl and falls back to implementations that are orders of magnitude slower

i had similar troube with borg and had to elevate it by constructing a buildEnv, with headers and libs reunited (which is not nice but worked)
