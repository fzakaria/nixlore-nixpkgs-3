From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various nixos/gitlab fixes
Date: Wed, 06 Jun 2018 11:19:25 +0000
Message-ID: <41495.c395033757@nixpkgs.nixlore.dev>
In-Reply-To: <41495@nixpkgs.nixlore.dev>
References: <41495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41495#issuecomment-395033757
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with Gitaly is that ruby-cd is not wrapped, adding 
`  buildInputs = [rubyEnv.wrappedRuby];`
fixes the problem

Opened #41566.
