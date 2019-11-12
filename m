From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rubygems with native extensions reference /bin/sh directly
Date: Tue, 12 Nov 2019 22:00:25 +0000
Message-ID: <73310.c553136141@nixpkgs.nixlore.dev>
In-Reply-To: <73310@nixpkgs.nixlore.dev>
References: <73310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73310#issuecomment-553136141
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other possibility is that we're allowing access to `/bin/sh` for some reason, though I don't see any references to that in the sandbox. On macOS 10.15 `/bin/sh` actually access `/private/var/select/sh` which then causes it to execute `/bin/bash`.
