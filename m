From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby.dev
Date: Wed, 09 Mar 2016 21:21:56 +0000
Message-ID: <13601.c194511534@nixpkgs.nixlore.dev>
In-Reply-To: <13601@nixpkgs.nixlore.dev>
References: <13601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13601#issuecomment-194511534
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the inspiration. How about like this ^ 0135df8adb4e365cafc629d3c812870ff6da8a65

I think the rubyEngine passthrough covers the name already. On jruby's irb I get:

```
irb(main):001:0> RUBY_ENGINE
=> "jruby"
irb(main):002:0> RUBY_ENGINE_VERSION
=> "9.0.5.0"
irb(main):003:0> RUBY_VERSION
=> "2.2.3"
```

I also had a brief look to produce a jruby.dev version and if gems could be installed by swapping ruby = jruby but it's a bit too much effort for now. Do you know what all the passtrough are for ? It seems to me that we should just be exporting the ruby.engine ruby.engineVersion and ruby.version and infer the libPath and gemPath ? I'm happy do discuss all of this on IRC if you want.
