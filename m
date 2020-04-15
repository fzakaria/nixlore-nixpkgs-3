From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.8.10 -> 12.10.6
Date: Wed, 15 Apr 2020 14:16:04 +0000
Message-ID: <85293.c614066627@nixpkgs.nixlore.dev>
In-Reply-To: <85293@nixpkgs.nixlore.dev>
References: <85293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85293#issuecomment-614066627
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushing to repository gives this:

```
remote:
remote: ========================================================================
remote:
remote: Internal API error (500)
remote:
remote: ========================================================================
remote:
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

This seems have the same cause as the previous problem:

```
Apr 15 14:14:26 lab unicorn[1547]: I, [2020-04-15T14:14:26.027059 #1605]  INFO -- : Started POST "/api/v4/internal/allowed" for 127.0.0.1 at 2020-04-15 14:14:26 +0000
Apr 15 14:14:26 lab unicorn[1547]: /nix/store/z3zwr9hfd9n9p90vgb9g5q7wkw2cq9nl-ruby2.7.1-json-1.8.6/lib/ruby/gems/2.7.0/gems/json-1.8.6/lib/json/common.rb:155: warning: Using the last argument as keyword parameters is deprecated
Apr 15 14:14:26 lab unicorn[1547]: F, [2020-04-15T14:14:26.049237 #1605] FATAL -- :
Apr 15 14:14:26 lab unicorn[1547]: ArgumentError (wrong number of arguments (given 3, expected 1..2)):
Apr 15 14:14:26 lab unicorn[1547]:
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/middleware/rails_queue_duration.rb:27:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/metrics/rack_middleware.rb:17:in `block in call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/metrics/transaction.rb:62:in `run'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/metrics/rack_middleware.rb:17:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/request_profiler/middleware.rb:17:in `call'
Apr 15 14:14:26 lab unicorn[1547]: ee/lib/gitlab/jira/middleware.rb:19:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/middleware/go.rb:20:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/etag_caching/middleware.rb:13:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/middleware/multipart.rb:122:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/middleware/read_only/controller.rb:53:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/middleware/read_only.rb:18:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/middleware/basic_health_check.rb:25:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/middleware/request_context.rb:23:in `call'
Apr 15 14:14:26 lab unicorn[1547]: config/initializers/fix_local_cache_middleware.rb:9:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/metrics/requests_rack_middleware.rb:49:in `call'
Apr 15 14:14:26 lab unicorn[1547]: lib/gitlab/middleware/release_env.rb:12:in `call'
```
