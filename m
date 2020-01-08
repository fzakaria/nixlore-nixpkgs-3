From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reduce AsciiDoctor closure size
Date: Wed, 08 Jan 2020 16:58:37 +0000
Message-ID: <77149.c572161146@nixpkgs.nixlore.dev>
In-Reply-To: <77149@nixpkgs.nixlore.dev>
References: <77149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77149#issuecomment-572161146
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect there will be packages that relied on the libxml2 Python
bindings being propagated, but don't know how I'd identify them.  The
libxml2 change is too big for nix-review to handle.  Any ideas?

Can you make this PR without libxml2? Potentially that PR could merged straight into master and then send the libxml2 changes to staging.

Another solution would be to add a withPython parameter to libxml2 and then override the version without the python packages just for ruby and its dependencies.
