From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] nodejs: Flag to disable building with openSSL
Date: Sat, 19 Nov 2016 02:43:23 +0000
Message-ID: <20513.c261687982@nixpkgs.nixlore.dev>
In-Reply-To: <20513@nixpkgs.nixlore.dev>
References: <20513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20513#issuecomment-261687982
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not really sold on the idea.

Re: attack surface, when the attack surface embeds a sizable part of a browser, I'm not sure disabling openssl is really a helpful move. Can you provide specifics on why this is a big improvement?

FWIW OpenSSL is useful for much more than just networking. For example, nodejs's [random number generator](https://github.com/nodejs/node/issues/5798) ([while not perfect](https://paragonie.com/blog/2016/05/how-generate-secure-random-numbers-in-various-programming-languages#nodejs-csprng)) depends upon OpenSSL. Removing this functionality will certainly be surprising.

Re: libressl, using LibreSSL doesn't change you from pretending to be secure vs. being actually secure. Secure isn't a binary thing, it is a spectrum and usually you need a threat matrix to really understand what is worth protecting against.
