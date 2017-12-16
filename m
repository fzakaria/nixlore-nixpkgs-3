From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Sat, 16 Dec 2017 03:20:00 +0000
Message-ID: <32732.c352157039@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-352157039
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the extensive reply!

Yes, CI has set up tokens, but developers have personal tokens. CI has environment variables. Most developers use package-manager-specific configuration files (like `~/.m2/settings.xml`).

Setting up a proxy seems like defeating the purpose of personal tokens, so I'm guessing I can't push such a thing into a company. However, the `impureEnvVars` is an interesting one. Would it be possible to use that to pass along an `Authentication` header or `-u username:password`?

In addition, as there are multiple different sources where files need to be retrieved from, the authentication information would need to be set based on the domain-name of the url being retrieved. From what I gather from `impureEnvVars` in `fetchurl`, this is not available yet.

https://github.com/NixOS/nix/blob/8efe937a350eca57cbc3cb9837f28d985e0d281f/corepkgs/fetchurl.nix#L25-L31

Is that correct? If so, would adding something alike to nixpkgs be worth the time?
