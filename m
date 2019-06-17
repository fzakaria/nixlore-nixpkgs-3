From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Mon, 17 Jun 2019 16:17:58 +0000
Message-ID: <61974.c502751861@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#issuecomment-502751861
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need full store paths ? we just need the CVE identifiers to know if a CVE is patched or not.

Alright, I had missed the following part:

> CVE patches would have a filename that mentions the CVE id

That changes it. Basically, you'll state that "it is patched for" but how...you don't know. That might be okay.

> Can you explain a bit more what you're trying to suggest, I don't see at all what does pure evaluation has to do with the context of this PR.

You mentioned you don't always have the Nix expressions available for a certain machine. There are ways to include those, so you could eval then after all. Unfortunately, the current solution is not very good, and so we should use pure eval.
