From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken haskellng pkg
Date: Wed, 28 Jan 2015 22:28:51 +0000
Message-ID: <6038.c71930418@nixpkgs.nixlore.dev>
In-Reply-To: <6038@nixpkgs.nixlore.dev>
References: <6038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6038#issuecomment-71930418
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that would do it. Personally, I like the `markBrokenVersion` function, too, because it will throw an assertion error every time an update to the package arrives, i.e. if someone were to publish an update to `lushtags`, then we'd notice that the "broken" mark needs to be checked whether it still applies. The `markBroken` function won't do that; if an update of `lushtags` arrives, it will be marked broken and no-one will notice. Not sure what's more appropriate for `lushtags`.
