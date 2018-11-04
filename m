From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Sun, 04 Nov 2018 13:46:53 +0000
Message-ID: <49595.c435671041@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-435671041
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think "url" is a bit too general, considering that something fetched by fetchFromGitHub could end up in pretty much any context. If I have a thing with `thing.url` I'd kind of expect that that's where I can fetch the thing with a simple http request, which is not exactly the case. So even if go supports an `https://` prefix I think the name shouldn't be "url".
What about "abbreviation", because it's not really a URL?
