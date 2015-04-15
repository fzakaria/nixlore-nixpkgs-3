From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bring back `rubyLibs`, as people are still using it.
Date: Wed, 15 Apr 2015 09:39:20 +0000
Message-ID: <6580.c93285032@nixpkgs.nixlore.dev>
In-Reply-To: <6580@nixpkgs.nixlore.dev>
References: <6580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6580#issuecomment-93285032
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin From my point of view, bundix is for Ruby applications (during development and for packaging). There's quite a lot of software in the Ruby ecosystem that's not necessarily available as a gem. So basically bundix is supposed to be a wrapper around Bundler (to piggyback on its dependency management), but bundix itself should reuse nixpkgs existing buildRubyGem infrastructure. If you just want to use an existing gem, you shouldn't need bundix.
