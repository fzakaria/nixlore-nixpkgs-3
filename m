From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: init module
Date: Sat, 21 Jan 2017 14:50:46 +0000
Message-ID: <19363.c274266201@nixpkgs.nixlore.dev>
In-Reply-To: <19363@nixpkgs.nixlore.dev>
References: <19363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19363#issuecomment-274266201
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I fixed the issues. Can you test again?

The sed expression was the result of [this](https://github.com/NixOS/nixpkgs/pull/19361#issuecomment-253174747) discussion. gogs writes git hooks with absolute paths pointing to the gogs binary, and if the binary path changes, the hook scripts are not rewritten automatically.
