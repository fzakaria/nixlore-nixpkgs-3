From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix typing-induced bugs
Date: Mon, 01 Apr 2019 19:28:39 +0000
Message-ID: <58702.c478713183@nixpkgs.nixlore.dev>
In-Reply-To: <58702@nixpkgs.nixlore.dev>
References: <58702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58702#issuecomment-478713183
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schneefux can you give this a test, please? I don't personally use those two features, which is why those errors slipped through. Therefore tried to improve test coverage for those.

This should also fix the issue you would have come up with next, as `initialScript` was wrongly typed by me as multiline as I thought it's something like `extraConfig`, while it is actually a file. Should also stop `initialScript` from turning up in /nix/store, as you brought to my mind that people will likely store credentials in it as there is no other way to create users with passwords declaratively.
