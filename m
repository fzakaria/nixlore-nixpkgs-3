From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Prometheus: upgrade configuration module to use the 2.x package
Date: Wed, 05 Sep 2018 07:07:25 +0000
Message-ID: <46069.c418622759@nixpkgs.nixlore.dev>
In-Reply-To: <46069@nixpkgs.nixlore.dev>
References: <46069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46069#issuecomment-418622759
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've thought about this a lot in the past. I don't think it's a good idea to update prometheus to 2.x quietly because old data won't be available anymore as you've already mentioned. On the other hand I agree that we have to update to 2.x as soon as possible.

Also, some options slightly changed but we've already made these changes in our fork (we've got a dedicated `services.prometheus2` module) and I would be happy to merge those into your PR.

If we do this like you propose, we would have to at least mention this change in the release notes because it is a backwards-incompatible change.

@vcunat & @samueldr What do you think about this change for 18.09? Do you think that adding a new `services.prometheus2` module might be better than breaking current setups?
