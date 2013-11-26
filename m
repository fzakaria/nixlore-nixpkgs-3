From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add robomongo, a GUI for exploring mongodb data and building queries.
Date: Tue, 26 Nov 2013 20:31:53 +0000
Message-ID: <1276.c29331093@nixpkgs.nixlore.dev>
In-Reply-To: <1276@nixpkgs.nixlore.dev>
References: <1276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1276#issuecomment-29331093
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fignuts,

Some comments.

I think you can remove the custom buildPhase and installPhase if you just patch out the erroneous '}' at line 142 in CMakeLists.txt. (And then move "rm robomongo.sh" to postFixup?)

Can you write a comment in the expression about why you remove robomongo.sh?

A part of the patch seems to be build fixes. Is the patch submitted upstream? (Also the '}' typo should be reported upstream.) And a comment on top of the patch file would be nice.

When is the final version expected to be released? Packaging releases is preferred over release candidates, but if the release not arriving soon I think we can add this rc.

Nitpick: meta.description should begin with upper case.
