From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml packaging seems broken e.g. ocsigen
Date: Thu, 17 Sep 2015 19:22:22 +0000
Message-ID: <9749.c141194569@nixpkgs.nixlore.dev>
In-Reply-To: <9749@nixpkgs.nixlore.dev>
References: <9749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9749#issuecomment-141194569
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. I’ve applied the patch in fb09fca7b78d49f7e251b67af3482a43b58f1197, including `sqlite3` as you rightly suggested.

I agree that this is a quick fix and not very satisfying. I’ve no better suggestion though. It cannot be entirely solved in the library derivations: programs that perform dynamic loading should be wrapped to capture the build-time value of the environment variable.
