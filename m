From: "zetavg" <zetavg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [buildRubyGem] [Proposal] Install just one copy for the same gem with different dependencies
Date: Tue, 02 Apr 2019 18:46:30 +0000
Message-ID: <58835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58835
X-GitHub-Login: zetavg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, if we have a project which depends on `pry-0.12.2`, gems in the Nix Store may end up like this:

![](https://user-images.githubusercontent.com/3784687/55427213-17e97f80-55b9-11e9-9b53-19778bee29c4.jpeg)

And if there's another project also depends on `pry-0.12.2`, but for some reason the `coderay` dependency gem of `pry 0.12.2` is resolved to a different version, we will end up having two copies of the same `pry-0.12.2`, one depends on `coderay-1.1.2` and another on `coderay-1.1.0`:

![](https://user-images.githubusercontent.com/3784687/55427299-410a1000-55b9-11e9-93dd-5b37e260c64c.jpeg)

The two `pry-0.12.2`s have no difference of the gem (`./lib`), having n copies in the nix store may be a waste of space, especially for development environments that has a lot of different ruby projects, and some gems having native dependencies which needs time to compile and consumes lots of space. This is also a drawback comparing to Bundler, which will just install one copy of the gem.

Diff of two ruby2.5.3-pry-0.12.2, difference is only in binstubs and nix-support
```diff
$ diff --recursive /nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2 /nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2
diff --recursive /nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2/bin/pry /nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2/bin/pry
14c14
<     ["/nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2/lib/ruby/gems/2.5.0", "/nix/store/w35mxdvsphcn0yvhjxjsyrqd9agj8p1m-ruby2.5.3-coderay-1.1.2/lib/ruby/gems/2.5.0", "/nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2/lib/ruby/gems/2.5.0", "/nix/store/92ypjl979zimr8jvwachqdjg1n7bcvir-ruby-2.5.3/lib/ruby/gems/2.5.0", "/nix/store/w35mxdvsphcn0yvhjxjsyrqd9agj8p1m-ruby2.5.3-coderay-1.1.2/lib/ruby/gems/2.5.0", "/nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2/lib/ruby/gems/2.5.0", "/nix/store/92ypjl979zimr8jvwachqdjg1n7bcvir-ruby-2.5.3/lib/ruby/gems/2.5.0", "/nix/store/w35mxdvsphcn0yvhjxjsyrqd9agj8p1m-ruby2.5.3-coderay-1.1.2/lib/ruby/gems/2.5.0", "/nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2/lib/ruby/gems/2.5.0"]
---
>     ["/nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2/lib/ruby/gems/2.5.0", "/nix/store/7vyalsbj32fsxzc5i17wk7c8zwq2vv13-ruby2.5.3-coderay-1.1.0/lib/ruby/gems/2.5.0", "/nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2/lib/ruby/gems/2.5.0", "/nix/store/92ypjl979zimr8jvwachqdjg1n7bcvir-ruby-2.5.3/lib/ruby/gems/2.5.0", "/nix/store/7vyalsbj32fsxzc5i17wk7c8zwq2vv13-ruby2.5.3-coderay-1.1.0/lib/ruby/gems/2.5.0", "/nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2/lib/ruby/gems/2.5.0", "/nix/store/92ypjl979zimr8jvwachqdjg1n7bcvir-ruby-2.5.3/lib/ruby/gems/2.5.0", "/nix/store/7vyalsbj32fsxzc5i17wk7c8zwq2vv13-ruby2.5.3-coderay-1.1.0/lib/ruby/gems/2.5.0", "/nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2/lib/ruby/gems/2.5.0"]
diff --recursive /nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2/nix-support/gem-meta/install-path /nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2/nix-support/gem-meta/install-path
1c1
< /nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2/lib/ruby/gems/2.5.0/gems/pry-0.12.2
\ No newline at end of file
---
> /nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2/lib/ruby/gems/2.5.0/gems/pry-0.12.2
\ No newline at end of file
diff --recursive /nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2/nix-support/propagated-build-inputs /nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2/nix-support/propagated-build-inputs
1c1
< /nix/store/w35mxdvsphcn0yvhjxjsyrqd9agj8p1m-ruby2.5.3-coderay-1.1.2 /nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2
\ No newline at end of file
---
> /nix/store/7vyalsbj32fsxzc5i17wk7c8zwq2vv13-ruby2.5.3-coderay-1.1.0 /nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2
\ No newline at end of file
diff --recursive /nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2/nix-support/propagated-user-env-packages /nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2/nix-support/propagated-user-env-packages
1c1
< /nix/store/w35mxdvsphcn0yvhjxjsyrqd9agj8p1m-ruby2.5.3-coderay-1.1.2 /nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2
\ No newline at end of file
---
> /nix/store/7vyalsbj32fsxzc5i17wk7c8zwq2vv13-ruby2.5.3-coderay-1.1.0 /nix/store/3sdki0d156b4kmd56g3bvfw56qp6x0xj-ruby2.5.3-method_source-0.9.2
\ No newline at end of file
diff --recursive /nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2/nix-support/setup-hook /nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2/nix-support/setup-hook
1,2c1,2
< addToSearchPath GEM_PATH /nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2/lib/ruby/gems/2.5.0
< addToSearchPath RUBYLIB /nix/store/na21bnxq4ynbv50j1q5fr5myq3q519bk-ruby2.5.3-pry-0.12.2/lib/ruby/gems/2.5.0/gems/pry-0.12.2/lib
---
> addToSearchPath GEM_PATH /nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2/lib/ruby/gems/2.5.0
> addToSearchPath RUBYLIB /nix/store/9z645czx7zwswx68lp5gfm6k4h3rbj37-ruby2.5.3-pry-0.12.2/lib/ruby/gems/2.5.0/gems/pry-0.12.2/lib
```
My suggestion is to create wrappers derivations, which does not actually contains the content of a gem, but provides the dependency data, to deal with the same gem but with different dependencies. So we can have only one actual copy of a specific gem in the Nix Store, rather then n copies:

![](https://user-images.githubusercontent.com/3784687/55427744-41ef7180-55ba-11e9-83d3-7a4f49d2ef4b.jpeg)

The content of a gem wrapper may look like this:
```
$ ls -al /nix/store/m1dnknhj84f8caq9j5knhhvra0j4yd6j-rubyx.x.x-gem-x.x.x
...
dr-xr-xr-x    ... root wheel     ... Jan  1  1970 bin
dr-xr-xr-x    ... root wheel     ... Jan  1  1970 lib -> /nix/store/92ypjl979zimr8jvwachqdjg1n7bcvir-rubyx.x.x-gem-x.x.x
dr-xr-xr-x    ... root wheel     ... Jan  1  1970 nix-support
```
Here's my override on `buildRubyGem` to implement this: https://github.com/zetavg/nix-packages/blob/master/pkgs/development/ruby/gem/default.nix

How do you think about this solution? If it sounds good, I can reorganize the code and make it into a PR :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58835
