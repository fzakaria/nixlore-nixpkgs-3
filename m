From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.platforms is broken
Date: Tue, 30 Apr 2019 03:16:45 +0000
Message-ID: <60345.c487810033@nixpkgs.nixlore.dev>
In-Reply-To: <60345@nixpkgs.nixlore.dev>
References: <60345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60345#issuecomment-487810033
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done because we needed finer-grained filters than what the `system` attribute provides. I reused how the `is*` attributes are made to get something sufficiently expressive and still reflectable. (C.f. how screwed the website would be if we used arbitratry functions—no way to reflect.)

I'm opening to changing to something else, but it can't go back to a simple list. There are wayyyy to many platforms (combinatorial explosion) for that to work.

On the other hand, given a fixed list of, say, cached platforms, I can filter them. That would give the website something to display again.
