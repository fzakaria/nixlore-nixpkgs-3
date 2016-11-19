From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] nodejs: Flag to disable building with openSSL
Date: Sat, 19 Nov 2016 04:52:43 +0000
Message-ID: <20513.c261693589@nixpkgs.nixlore.dev>
In-Reply-To: <20513@nixpkgs.nixlore.dev>
References: <20513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20513#issuecomment-261693589
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: attack surface, when the attack surface embeds a sizable part of a browser, I'm not sure disabling openssl is really a helpful move. Can you provide specifics on why this is a big improvement?

It's not too big, but every little bit helps.

> FWIW OpenSSL is useful for much more than just networking. For example, nodejs's random number generator (while not perfect) depends upon OpenSSL. Removing this functionality will certainly be surprising.

Indeed, and some node applications need neither SSL nor CPRNGs. :)

> Re: libressl, using LibreSSL doesn't change you from pretending to be secure vs. being actually secure. Secure isn't a binary thing, it is a spectrum and usually you need a threat matrix to really understand what is worth protecting against.

Yeah, of course. It does, however, significantly reduce the number of CVEs applicable, which is pretty much always a good thing.

Reguardless, nodejs itself ships with the option to disable SSL (if you look at the changes in the PR, you'll see that I'm merely adding the "--without-ssl" build flag). Likewise, a huge part of the usefulness of nodejs is `npm`, and there is a `enableNpm` flag. For something as heavyweight as nodejs, I think having some ability to configure it to your needs is always a good thing.
