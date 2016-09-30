From: "cessationoftime" <cessationoftime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstash: wrapProgram to provide jre at runtime
Date: Fri, 30 Sep 2016 02:32:09 +0000
Message-ID: <19096.c250644198@nixpkgs.nixlore.dev>
In-Reply-To: <19096@nixpkgs.nixlore.dev>
References: <19096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19096#issuecomment-250644198
X-GitHub-Login: cessationoftime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the rspec binary needs to be wrapped as well, same issue. Will update PR shortly.  But after wrapping it so it can find the jre I am getting a new error:

``` bash
Bundler::GemNotFound: Could not find rake-11.2.2 in any of the sources
      materialize at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/vendor/bundle/jruby/1.9/gems/bundler-1.9.10/lib/bundler/spec_set.rb:92
             map! at org/jruby/RubyArray.java:2446
      materialize at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/vendor/bundle/jruby/1.9/gems/bundler-1.9.10/lib/bundler/spec_set.rb:85
            specs at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/vendor/bundle/jruby/1.9/gems/bundler-1.9.10/lib/bundler/definition.rb:132
        specs_for at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/vendor/bundle/jruby/1.9/gems/bundler-1.9.10/lib/bundler/definition.rb:177
  requested_specs at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/vendor/bundle/jruby/1.9/gems/bundler-1.9.10/lib/bundler/definition.rb:166
  requested_specs at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/vendor/bundle/jruby/1.9/gems/bundler-1.9.10/lib/bundler/environment.rb:18
            setup at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/vendor/bundle/jruby/1.9/gems/bundler-1.9.10/lib/bundler/runtime.rb:13
            setup at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/vendor/bundle/jruby/1.9/gems/bundler-1.9.10/lib/bundler.rb:122
           setup! at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/lib/bootstrap/bundler.rb:64
           (root) at /nix/store/cbfsfn5wiy8gmfzvavv19dwhdsjlsmlm-logstash-2.3.4/lib/bootstrap/rspec.rb:3
```
