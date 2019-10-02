From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gitlab: 12.1.6 -> 12.3.0
Date: Wed, 02 Oct 2019 18:04:23 +0000
Message-ID: <69325.c537612010@nixpkgs.nixlore.dev>
In-Reply-To: <69325@nixpkgs.nixlore.dev>
References: <69325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69325#issuecomment-537612010
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I suspect that `gitlab-ee` fails with,
```
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: rake aborted!
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: NoMethodError: undefined method `mysql?' for Gitlab::Database:Module
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ph31hylpcjdziv17iif1qjgnwy97hw8b-gitlab-ee-12.3.2/share/gitlab/config/initializers/active_record_mysql_timestamp.rb:7:in `<top (required)>'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/acrnaqnibcqfr9n4x5zdfpvbiyc9g4nd-ruby2.5.5-activesupport-5.2.3/lib/ruby/gems/2.5.0/gems/activesupport-5.2.3/lib/active_support/dependencies.rb:285:in `load'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/acrnaqnibcqfr9n4x5zdfpvbiyc9g4nd-ruby2.5.5-activesupport-5.2.3/lib/ruby/gems/2.5.0/gems/activesupport-5.2.3/lib/active_support/dependencies.rb:285:in `block in load'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/acrnaqnibcqfr9n4x5zdfpvbiyc9g4nd-ruby2.5.5-activesupport-5.2.3/lib/ruby/gems/2.5.0/gems/activesupport-5.2.3/lib/active_support/dependencies.rb:257:in `load_dependency'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/acrnaqnibcqfr9n4x5zdfpvbiyc9g4nd-ruby2.5.5-activesupport-5.2.3/lib/ruby/gems/2.5.0/gems/activesupport-5.2.3/lib/active_support/dependencies.rb:285:in `load'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/engine.rb:657:in `block in load_config_initializer'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/acrnaqnibcqfr9n4x5zdfpvbiyc9g4nd-ruby2.5.5-activesupport-5.2.3/lib/ruby/gems/2.5.0/gems/activesupport-5.2.3/lib/active_support/notifications.rb:170:in `instrument'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/engine.rb:656:in `load_config_initializer'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/engine.rb:614:in `block (2 levels) in <class:Engine>'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/engine.rb:613:in `each'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/engine.rb:613:in `block in <class:Engine>'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/initializable.rb:32:in `instance_exec'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/initializable.rb:32:in `run'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/initializable.rb:61:in `block in run_initializers'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/initializable.rb:50:in `each'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/initializable.rb:50:in `tsort_each_child'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/initializable.rb:60:in `run_initializers'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/application.rb:361:in `initialize!'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ph31hylpcjdziv17iif1qjgnwy97hw8b-gitlab-ee-12.3.2/share/gitlab/config/environment.rb:6:in `<top (required)>'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/acrnaqnibcqfr9n4x5zdfpvbiyc9g4nd-ruby2.5.5-activesupport-5.2.3/lib/ruby/gems/2.5.0/gems/activesupport-5.2.3/lib/active_support/dependencies.rb:291:in `require'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/acrnaqnibcqfr9n4x5zdfpvbiyc9g4nd-ruby2.5.5-activesupport-5.2.3/lib/ruby/gems/2.5.0/gems/activesupport-5.2.3/lib/active_support/dependencies.rb:291:in `block in require'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/acrnaqnibcqfr9n4x5zdfpvbiyc9g4nd-ruby2.5.5-activesupport-5.2.3/lib/ruby/gems/2.5.0/gems/activesupport-5.2.3/lib/active_support/dependencies.rb:257:in `load_dependency'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/acrnaqnibcqfr9n4x5zdfpvbiyc9g4nd-ruby2.5.5-activesupport-5.2.3/lib/ruby/gems/2.5.0/gems/activesupport-5.2.3/lib/active_support/dependencies.rb:291:in `require'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/application.rb:337:in `require_environment!'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/ihx2vzc5qnzlq31m4wm2x4drpr8v88jn-ruby2.5.5-railties-5.2.3/lib/ruby/gems/2.5.0/gems/railties-5.2.3/lib/rails/application.rb:520:in `block in run_tasks_blocks'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: /nix/store/488nkhl1ys627sch7mjmi0kf30jhng83-gitlab-env-12.3.2/lib/ruby/gems/2.5.0/gems/rake-12.3.2/exe/rake:27:in `<top (required)>'
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: Tasks: TOP => db:migrate => db:load_config => environment
Oct 02 14:01:45 gitlab.haskell.org z0x511y6dv9fzi5an58l7j7n5xyandvn-unit-script-gitlab-pre-start[18032]: (See full trace by running task with --trace)
```
