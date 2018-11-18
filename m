From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Sun, 18 Nov 2018 09:30:25 +0000
Message-ID: <46403.c439679224@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-439679224
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, after digging this I now feel like going through all multi-output python packages and removing multiple outputs from those that have dev output empty. What is the point of the empty dev output anyway?

Yes, we should remove multiple outputs in case of Python packages because it doesn't work. As soon as an output is defined, the `propagated-build-inputs` is no longer written it seems.

The original idea was to get certain build-time dependencies out of a closure if I understood correctly, but that seems to have been resolved elsewhere already.
