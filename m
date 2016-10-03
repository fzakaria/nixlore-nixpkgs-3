From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Mon, 03 Oct 2016 07:40:25 +0000
Message-ID: <19180.c251044687@nixpkgs.nixlore.dev>
In-Reply-To: <19180@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#issuecomment-251044687
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I've already gone down that path once, I found that the Gemfile.lock doesn't contain any information about the gem groups. For that reason, working backwards to create a deterministic Gemfile is rather hard if you want to actually use it in applications that use `Bundler.setup(:test)` or the like.

In theory I could extract that information in a more-or-less hacky way in Bundix, basically building my own DSL that only listens to `group` and `gem` calls.
I made a quick demo for how I imagine it would work. Of course this will fail for some Gemfiles...

https://gist.github.com/manveru/dcd16bc85e05016869a517fd4ffa558c
