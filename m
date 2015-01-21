From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Pleasant ruby
Date: Wed, 21 Jan 2015 02:09:05 +0000
Message-ID: <4677.c70772695@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677#issuecomment-70772695
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric @7c6f434c @Phreedom 

This is actually almost done - maybe another hour or two of work. The plan is to merge this in tomorrow and send a message to the mailing list.

Concretely, the only thing left to do is allow for sending gem build arguments through bundler (e.g. `"--with-xml2-lib=${libxml2}/lib"`).

It's rather frustrating that this dragged out for so long, but there were a number of subtle challenges going with the general approach that I co-authored with @joelteon and @aflatter. We were serializing the Gemfile.lock as a nix expression, which was (and still is) fantastic, but then we were trying to make the RubyGem resolution work by installing the gems via `gem install` and manipulating `$GEM_PATH`, rather than letting bundler do proper loading. This posed a number of problems: as a developer, I couldn't point `bundle exec` at the build artifacts, frameworks that try to use `Bundler.require(:default)` completely explode, etc. So a couple days ago I said "screw it, I'll just rewrite the damned thing".

I now have a system in place that hooks into bundler and lets it do the whole install. It's absolutely wonderful, and seems to work really, really well. I'll write up more details in the email I'm going to send tomorrow.
