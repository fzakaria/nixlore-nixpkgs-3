From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: the bundle command doesn't work with the rake package
Date: Mon, 22 May 2017 14:41:00 +0000
Message-ID: <25623.c303120135@nixpkgs.nixlore.dev>
In-Reply-To: <25623@nixpkgs.nixlore.dev>
References: <25623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25623#issuecomment-303120135
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that you cannot currently have 2 ruby programs in the same environment (user or system) as they will clash, which is what you are seeing here.

The way to work around that is to do the following:

a) Only stick bundler in your environment as you will need this to bootstrap the remaining ruby bits

b) Create a ```Gemfile``` that references ```rake``` and whichever other gems you need

c) Use ```direnv``` in the directory with the Gemfile so that all gems are self-contained.

It's really quite ugly, yes, but that's how I'm doing it here.
