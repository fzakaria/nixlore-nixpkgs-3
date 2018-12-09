From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pro-office-calculator: init at 1.0.6
Date: Sun, 09 Dec 2018 19:31:59 +0000
Message-ID: <51677.c445564501@nixpkgs.nixlore.dev>
In-Reply-To: <51677@nixpkgs.nixlore.dev>
References: <51677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51677#issuecomment-445564501
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The illegal instruction is rdrand, and indeed my processor does not support it.
Given the backtrace, it seems this is not a bug in pro-office-calculator, but deeper in the dependency tree. Maybe the libstdc++ is built with rdrand support mandatory (this would surprise me, but...)
In any case it is probably not a blocker for your PR.
