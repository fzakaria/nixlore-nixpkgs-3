From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.5.3 -> 2.6.1
Date: Tue, 07 May 2019 17:15:03 +0000
Message-ID: <54582.c490169450@nixpkgs.nixlore.dev>
In-Reply-To: <54582@nixpkgs.nixlore.dev>
References: <54582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54582#issuecomment-490169450
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I definitely think we should hold off on this until the gem build
issue is addressed.

To address that, we have a few options:

1. Apply that patch to our packaged RubyGems 3.0.3. This is what Fedora
   has done.
2. Wait for a new release of RubyGems that includes the fix.
3. Wait for a new release of RubyGems that includes the fix, and then a
   new release of Ruby that includes that version of RubyGems.

On one hand, it's probably not hurting anybody that Ruby 2.5 is the
default instead of 2.6. On the other, we should probably fix Ruby 2.6
anyway for people who need that version, and if we're going to do that
(by backporting the patch), we'll have a working 2.6 so might as well
update the default anyway.

After thinking about this, I think we should backport the fix to
RubyGems 3.0.3, and then make Ruby 2.6 the default Ruby.

I'd like to hear opinions from at least one other person before I do
anything though, so: thoughts?
