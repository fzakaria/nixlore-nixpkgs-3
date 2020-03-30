From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow-bin build fails
Date: Mon, 30 Mar 2020 03:18:35 +0000
Message-ID: <73703.c605760661@nixpkgs.nixlore.dev>
In-Reply-To: <73703@nixpkgs.nixlore.dev>
References: <73703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73703#issuecomment-605760661
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still broken now in the 20.03 branch, and an update has other side effects:
py2 support is gone in the latest 1.15, also the naming scheme of the packages changed.
There are also incompatible dependencies (gast==0.2.2, opt-einsum, ...?).
Maybe the easiest fix is a private bundled downgraded tensorboard.
