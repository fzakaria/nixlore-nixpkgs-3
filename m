From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: Propagate build inputs, add $LDFLAGS
Date: Mon, 07 Oct 2019 02:08:13 +0000
Message-ID: <70466.c538815887@nixpkgs.nixlore.dev>
In-Reply-To: <70466@nixpkgs.nixlore.dev>
References: <70466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70466#issuecomment-538815887
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle there is nothing wrong with the current situation. It makes a perfect sense that if you want to compile something that uses, for example, the glfw, then you need to include the `glfw` dependency in your environment.

If V only supports limited number of libraries, it should be possible to make them all work out of the box. Perhaps putting them to the `propagatedBuildInputs` should be enough for most cases.
