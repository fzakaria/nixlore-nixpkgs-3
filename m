From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] nodejs: Flag to disable building with openSSL
Date: Sat, 19 Nov 2016 07:41:56 +0000
Message-ID: <20513.c261699465@nixpkgs.nixlore.dev>
In-Reply-To: <20513@nixpkgs.nixlore.dev>
References: <20513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20513#issuecomment-261699465
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling npm has a huge benefit for whenever you are creating runtime production environments which will mostly just invoke some service via node directly. It reduces the closure size considerably.

I do not see the same benefits with the ssl flag. I also do not think that anything that _can_ be configured _should_ also be configured.
