From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: add possibility to fetch release assets
Date: Tue, 21 Apr 2020 12:38:09 +0000
Message-ID: <85289.c617153032@nixpkgs.nixlore.dev>
In-Reply-To: <85289@nixpkgs.nixlore.dev>
References: <85289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85289#issuecomment-617153032
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented it now according to @grahamc's suggestion. I'm not sure, if it's worth merging it in this state though, I'd be interested in your opinions.

One idea to improve this would be to add support for fetching release assets of private repositories. This is not possible at all currently, because GitHub always returns a 404 on private release assets, even if you are authenticated. It'd be required to send two API requests in order to get an download URL for the download. I am unsure, if that might be beyond the scope of nixpkgs fetchers?
