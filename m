From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: prevent impure use of system Python
Date: Wed, 10 Jul 2019 03:34:38 +0000
Message-ID: <64262.c509893927@nixpkgs.nixlore.dev>
In-Reply-To: <64262@nixpkgs.nixlore.dev>
References: <64262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64262#issuecomment-509893927
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. It sounds like the CMake changes should be backed out. (For what it’s worth, I tried reverting the other commit, keeping only the CMake changes, and the resulting program did crash on launch as described in the original issue. So it makes sense that there’s not actually a CMake-related problem here and that the issue lies elsewhere.)
