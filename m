From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: build with gmime2 for now
Date: Thu, 19 Apr 2018 15:34:44 +0000
Message-ID: <39146.c382781076@nixpkgs.nixlore.dev>
In-Reply-To: <39146@nixpkgs.nixlore.dev>
References: <39146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39146#issuecomment-382781076
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is gmime2 with notmuch broken upstream as well?

From the conversations on ML I feel like gmime2 is kinda deprecated. It works for most things, but not for the advanced features (and I, for one, use said advanced features, so I'd like to keep them working).

So, if gmime3 update broke some tests I would just add `doCheck = false` to notmuch expression with a note to remove on update.
