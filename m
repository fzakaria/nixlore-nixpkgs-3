From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove configurable Java support in browsers, or comment that it does not work?
Date: Wed, 14 Oct 2020 14:58:07 +0000
Message-ID: <84909.c708459630@nixpkgs.nixlore.dev>
In-Reply-To: <84909@nixpkgs.nixlore.dev>
References: <84909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84909#issuecomment-708459630
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gebner You udated the `jre` argument to Chromium in [705ecdc](https://github.com/NixOS/nixpkgs/commit/705ecdc1927b5523f6e728f1418af8cfb0eceb88), do you know if it actually still works?

On the contrary, I didn't update anything in *chromium*.  Chromium was already using openjre8 (because `jre = jre8`).  I then updated the default `jre` attribute to `openjdk14`, and changed chromium to use `jre8` explicitly so that I don't need to rebuild it.

I have no idea what chromium uses the jre for, could we upgrade it to openjdk14?
