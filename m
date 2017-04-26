From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cross binutils
Date: Wed, 26 Apr 2017 05:23:21 +0000
Message-ID: <25232.c297241139@nixpkgs.nixlore.dev>
In-Reply-To: <25232@nixpkgs.nixlore.dev>
References: <25232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25232#issuecomment-297241139
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two issues are:

 - My previously-merged triple parsing see the mingw stuff as ambiguous. A change in this PR forces that thunk causing `mingw` builds to fail. The triple can be fixed CC @taktoa

 - the `ios-cross` stuff is broken because `cc-wrapper` doesn't support the prefixing. The original PR fully fixes `cc-wrapper` for all cross, but some linux tests break because of missing attributes. I do have a commit that props of `cc-wrapper` a bit---enough for `ios-cross` to build---though adding it causes more churn. CC @shlevy
