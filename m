From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Thu, 18 Jul 2019 20:22:27 +0000
Message-ID: <48762.c512972746@nixpkgs.nixlore.dev>
In-Reply-To: <48762@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#issuecomment-512972746
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe one of the issues is that burp's config looks like an INI file, but isn't. It must support multiple lines with the same key for some options like "keep". So this would need a special converter.
So the question is actually: Do we want a module that's basically ready to merge or do we reject it and ask for a rewrite of a special converter that's a lot more complicated than just having some additional options.
I think merging the options is better.
