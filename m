From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.8.10 -> 12.10.6
Date: Wed, 15 Apr 2020 14:06:26 +0000
Message-ID: <85293.c614061413@nixpkgs.nixlore.dev>
In-Reply-To: <85293@nixpkgs.nixlore.dev>
References: <85293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85293#issuecomment-614061413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When loading the admin dashboard, I get a message saying "Error loading the statistics. Please try again" and this appears in the gitlab.service log:

```
Apr 15 14:05:13 lab unicorn[1547]: F, [2020-04-15T14:05:13.518454 #1605] FATAL -- :
Apr 15 14:05:13 lab unicorn[1547]: ArgumentError (wrong number of arguments (given 3, expected 1..2)):
Apr 15 14:05:13 lab unicorn[1547]:
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/middleware/rails_queue_duration.rb:27:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/metrics/rack_middleware.rb:17:in `block in call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/metrics/transaction.rb:62:in `run'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/metrics/rack_middleware.rb:17:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/request_profiler/middleware.rb:17:in `call'
Apr 15 14:05:13 lab unicorn[1547]: ee/lib/gitlab/jira/middleware.rb:19:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/middleware/go.rb:20:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/etag_caching/middleware.rb:13:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/middleware/multipart.rb:122:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/middleware/read_only/controller.rb:53:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/middleware/read_only.rb:18:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/middleware/basic_health_check.rb:25:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/middleware/request_context.rb:23:in `call'
Apr 15 14:05:13 lab unicorn[1547]: config/initializers/fix_local_cache_middleware.rb:9:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/metrics/requests_rack_middleware.rb:49:in `call'
Apr 15 14:05:13 lab unicorn[1547]: lib/gitlab/middleware/release_env.rb:12:in `call'
