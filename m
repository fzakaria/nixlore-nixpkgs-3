From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-msgpack test fails when building on my machine due to encoding
Date: Sun, 11 Nov 2018 14:53:36 +0000
Message-ID: <50231.c437676571@nixpkgs.nixlore.dev>
In-Reply-To: <50231@nixpkgs.nixlore.dev>
References: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231#issuecomment-437676571
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps what's happening is that this issue arises because some _dependent_ package wasn't built with the sandbox on (sneaking in an impurity), and enabling the sandbox for these Python packages is already too late?

To test this hypothesis, I'm now recompiling everything up from glibc with the sandbox on, and will report when that's done.
