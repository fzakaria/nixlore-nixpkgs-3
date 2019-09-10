From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk8: replacing jre symlinking with copy
Date: Tue, 10 Sep 2019 18:34:42 +0000
Message-ID: <68382.c530065270@nixpkgs.nixlore.dev>
In-Reply-To: <68382@nixpkgs.nixlore.dev>
References: <68382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68382#issuecomment-530065270
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this introduced by #65247? I changed from using `lndir` to `ln -s` without realizing the problems it would cause, so it seems like the solution should just be to go back to using `lndir`, which should fix the problem without increasing the package size.
