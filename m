From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 15:47:26 +0000
Message-ID: <47222.r157943195@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#pullrequestreview-157943195
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd move the detection to `findElfs` instead. In addition I think using `file` for detecting ELFs is not a very good idea in the first place and we should change the detection method in `findElfs` altogether, because some magic files tend to have quite expensive search operations.
