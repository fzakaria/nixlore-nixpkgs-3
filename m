From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: more fixes to tests
Date: Wed, 18 Jul 2018 02:02:37 +0000
Message-ID: <43700.c405784679@nixpkgs.nixlore.dev>
In-Reply-To: <43700@nixpkgs.nixlore.dev>
References: <43700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43700#issuecomment-405784679
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to avoid the conditional and always patch like we are potentially going to run the tests?

Yes, but `ladspaPlugins` is a pretty heavy thing and I'm trying not to influence build times till there's a consensus of setting `doCheckByDefault` to `true`.

#43702 does similarly for `glib` for the same reason.
