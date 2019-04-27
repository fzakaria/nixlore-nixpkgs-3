From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httplz: init at 1.5.0
Date: Sat, 27 Apr 2019 04:58:49 +0000
Message-ID: <60304.c487255205@nixpkgs.nixlore.dev>
In-Reply-To: <60304@nixpkgs.nixlore.dev>
References: <60304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60304#issuecomment-487255205
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "http" collides with the very popular httpie's "http" so I named the package "httplz" and I only build the "httplz" binary.

Good catch! Well we could include the `http` binary and change the priorities so that httpie overrides this. But I think that adds an unnecessary maintenance burden for us. A user who wants the shorter name can just add an alias for themself.

Built and tested it - works fine :)
