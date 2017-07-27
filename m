From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baudline: use jack2 instead of jack1
Date: Thu, 27 Jul 2017 22:24:37 +0000
Message-ID: <27655.c318503578@nixpkgs.nixlore.dev>
In-Reply-To: <27655@nixpkgs.nixlore.dev>
References: <27655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27655#issuecomment-318503578
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon: I haven't tested jack in years. I read https://github.com/NixOS/nixpkgs/issues/11079 yesterday, thanks. Sounds to me that, perhaps among other things, we have a jack1 packaging issue.

How about changing this PR so that it only flips "jack = libjack2" in all-packages.nix (preserve expression signature). Assuming the two jack implementations _are_ interchangeable, that change feels more appropriate.

What do you think?
