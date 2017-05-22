From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab service: fix preStart script
Date: Mon, 22 May 2017 22:05:12 +0000
Message-ID: <26000.c303232786@nixpkgs.nixlore.dev>
In-Reply-To: <26000@nixpkgs.nixlore.dev>
References: <26000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26000#issuecomment-303232786
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some reading I found that the bash manpage states:

> When  the  ==  and != operators are used, the string to the right of the operator is considered a pattern […]. **The = operator is equivalent to ==.**

And `test` indeed only supports `=` for string matching. So I'll revert for now. Thanks for the explanation.
