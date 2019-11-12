From: "frio" <frio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: TLS not working because 'gnutls' cannot be loaded
Date: Tue, 12 Nov 2019 00:19:52 +0000
Message-ID: <73205.c552677238@nixpkgs.nixlore.dev>
In-Reply-To: <73205@nixpkgs.nixlore.dev>
References: <73205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73205#issuecomment-552677238
X-GitHub-Login: frio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also fix https://github.com/NixOS/nixpkgs/issues/65416, although I see you believe the issue is unrelated.  Thanks for this either way!

For context, I tried the suggested fix in that ticket (add glib-networking to the package) without joy, and was attempting to add gnutls directly to the package but received errors about gnutls/Python 3 being incompatible.  I didn't think to change the chrootenv, doh.

I'll have a play with your PR and the couple of hacks I've piled up to see if it/I can resolve #65416.
