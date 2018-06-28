From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Thu, 28 Jun 2018 19:36:36 +0000
Message-ID: <40689.c401148853@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-401148853
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note: I've independently attempted to build tensorflow 1.8 from source. Used older bazel 0.10 for this. Faced issue related to hardening:

NixOS appends -D_FORTIFY_SOURCE macro to any gcc arguments unless `hardeningDisable=all` is present in the environment. Our build expression sets this variable, but, unfortunately, tf1.8 prepends `env -` before every bazel action, so hardening become re-enabled. This eventually leads to "macro redefined" warning from gcc, and finally, -Werror does its job to stop the show. Ridiculous.

I couldn't find how to get through `env -` in bazel rules, but I think that cooking a special gcc without a hardening might help. What is a correct way to do it in NixOS? Probably, something related to `wrapCC` function.. Will be glad to hear opinions.
