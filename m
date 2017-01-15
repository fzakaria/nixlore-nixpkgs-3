From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Sun, 15 Jan 2017 19:49:12 +0000
Message-ID: <21875.r16721254@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#pullrequestreview-16721254
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice addition, I will note that the module system has a way to post-process options with the `apply` function of option definitions, but as the `either` type does not check for submodules, this could be a bit complicated.

One good thing is that the `coerceTo` function should keep the option definition locations, even after they got converted into modules.

I have one concern about this `coerceTo` function, which is that the error messages can report errors to code that the user did not wrote, which would generate potentially confusing error messages.  In which case I would agree that this would be a NixOS issue, if this happens.

In addition to the following comments, I recommend that you add test cases for this new `coerceTo` type. Including failing cases. (see `lib/tests/modules.sh`)
