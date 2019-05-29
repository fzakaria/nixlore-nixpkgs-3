From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengl: provide swrast as fallback when no GL drivers are found
Date: Wed, 29 May 2019 17:19:41 +0000
Message-ID: <62177.c497029976@nixpkgs.nixlore.dev>
In-Reply-To: <62177@nixpkgs.nixlore.dev>
References: <62177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62177#issuecomment-497029976
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is that mesa needs some headers from `libglvnd` to build but does not link to any library. This can be solved by making a `libglvnd-headers` package and using that instead, and checking that there are no references left to it.

Ok that sounds good! I will look into it now.

Otherwise does this seems like an okay thing to do? Things like nixGL would still be useful if you need the real drivers, but the fallback should be okay for at least some use cases.
