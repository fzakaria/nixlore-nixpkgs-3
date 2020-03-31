From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: Document the original bundle, not the bundlerApp's:
Date: Tue, 31 Mar 2020 15:12:17 +0000
Message-ID: <83804.c606689152@nixpkgs.nixlore.dev>
In-Reply-To: <83804@nixpkgs.nixlore.dev>
References: <83804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83804#issuecomment-606689152
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know if solargraph requires bundler explicitly, ie: `require "bundler"`?

One option that hasn't really been explored yet is that since we have all the gems, those could be composed together solely using `GEM_PATH` and skip bundler entirely at runtime. And if no gem is requiring `gem` directly, LOAD_PATH could also be used to compose the ruby libraries together.
