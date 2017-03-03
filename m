From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll creates read-only files
Date: Fri, 03 Mar 2017 21:37:33 +0000
Message-ID: <22858.c284076951@nixpkgs.nixlore.dev>
In-Reply-To: <22858@nixpkgs.nixlore.dev>
References: <22858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22858#issuecomment-284076951
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not. Will consider that – it seems that a fix would be a one-liner after [the copy from the site template](https://github.com/jekyll/jekyll/blob/0f2013114ccf68808bdd3e5699c6f9ad60aaa59c/lib/jekyll/commands/new.rb#L111) to do `FileUtils.chmod_R` or so.

But I'm not able to test easily if that's all that would be needed – the nixpkgs expression is quite behind, carrying jekyll 3.0.1 when current release is 3.4.1. I tried updating too, but ran into bundler problems, and I don't know much about ruby.
