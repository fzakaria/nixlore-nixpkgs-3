From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use "pipefail" in setup.sh
Date: Fri, 10 Oct 2014 11:21:48 +0000
Message-ID: <4453.c58642855@nixpkgs.nixlore.dev>
In-Reply-To: <4453@nixpkgs.nixlore.dev>
References: <4453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4453#issuecomment-58642855
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick `grep` revealed that there are many pipes like one in patchPhase (starting with potentially failing commands, like `cat`'ting a file) -- this might bring out some hidden bugs. I think that this is a good change.
