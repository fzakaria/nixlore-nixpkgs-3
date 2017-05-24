From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a service abstraction layer
Date: Wed, 24 May 2017 16:20:58 +0000
Message-ID: <26067.c303775879@nixpkgs.nixlore.dev>
In-Reply-To: <26067@nixpkgs.nixlore.dev>
References: <26067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26067#issuecomment-303775879
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did see that, but I don't think it will work in practice. For example:

* Alice adds a service that uses the abstraction layer.
* A while later, Bob improves the service by adding socket activation, but this breaks the service on systems that don't provide socket activation.
* Bob's improvement gets reverted because people were relying on the service working on those systems.

Now, maybe, somebody at this point steps up to add socket activation to the abstraction layer (and to all supported backends). But I don't think we should count on that. (Also, it won't work for all the non-portable stuff like cgroups.)
