From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_basho_R16B03: adding to main repository
Date: Tue, 15 Nov 2016 18:40:29 +0000
Message-ID: <20131.c260727961@nixpkgs.nixlore.dev>
In-Reply-To: <20131@nixpkgs.nixlore.dev>
References: <20131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20131#issuecomment-260727961
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny got it! `diameterc` was calling `/usr/bin/env escript`, which in this doesn't make sense. A linking to an existing `escript` was necessary. I've currently linked this to an existing Erlang install's escript. Couldn't find an `escript` pre-packaged binary within the basho OTP distribution.
