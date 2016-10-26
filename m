From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab cache directory
Date: Wed, 26 Oct 2016 13:32:51 +0000
Message-ID: <19828.c256348403@nixpkgs.nixlore.dev>
In-Reply-To: <19828@nixpkgs.nixlore.dev>
References: <19828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19828#issuecomment-256348403
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes of course:

```
Oct 26 12:56:27 chat-server systemd[1]: Starting gitlab.service...
Oct 26 12:56:27 chat-server gitlab-pre-start[5985]: tr: write error: Broken pipe
Oct 26 12:56:27 chat-server gitlab-pre-start[5985]: tr: write error
Oct 26 12:56:27 chat-server gitlab-pre-start[5985]: mkdir -p /var/gitlab/state/home/.ssh: OK
Oct 26 12:56:27 chat-server gitlab-pre-start[5985]: chmod 700 /var/gitlab/state/home/.ssh: OK
Oct 26 12:56:27 chat-server gitlab-pre-start[5985]: NOTICE:  extension "pg_trgm" already exists, skipping
Oct 26 12:56:27 chat-server gitlab-pre-start[5985]: CREATE EXTENSION
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:10: warning: already initialized constant Asana::Errors::APIError
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:10: warning: previous definition of APIError was here
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:20: warning: already initialized constant Asana::Errors::NotAuthorized
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:20: warning: previous definition of NotAuthorized was here
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:29: warning: already initialized constant Asana::Errors::Forbidden
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:29: warning: previous definition of Forbidden was here
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:38: warning: already initialized constant Asana::Errors::NotFound
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:38: warning: previous definition of NotFound was here
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:49: warning: already initialized constant Asana::Errors::ServerError
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:49: warning: previous definition of ServerError was here
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:65: warning: already initialized constant Asana::Errors::InvalidRequest
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:65: warning: previous definition of InvalidRequest was here
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:80: warning: already initialized constant Asana::Errors::RateLimitEnforced
Oct 26 12:56:53 chat-server gitlab-pre-start[5985]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:80: warning: previous definition of RateLimitEnforced was here
Oct 26 12:56:54 chat-server gitlab-pre-start[5985]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/version.rb:4: warning: already initialized constant Asana::VERSION
Oct 26 12:56:54 chat-server gitlab-pre-start[5985]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/version.rb:4: warning: previous definition of VERSION was here
Oct 26 12:57:00 chat-server gitlab-pre-start[5985]: Rails Error: Unable to access log file. Please ensure that /nix/store/6hvnar92zpdj88d5y1721kyx3dnaw1av-gitlab-8.12.6/share/gitlab/log/production.log exists and is writable (ie, make it writable for user and group:
Oct 26 12:57:06 chat-server gitlab-pre-start[5985]: ** [Raven] Raven 2.0.2 configured not to capture errors.
Oct 26 12:57:10 chat-server systemd[1]: Started gitlab.service.
Oct 26 12:57:15 chat-server /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/bin/unicorn[6057]: Refreshing Gem list
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:10: warning: already initialized constant Asana::Errors::APIError
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:10: warning: previous definition of APIError was here
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:20: warning: already initialized constant Asana::Errors::NotAuthorized
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:20: warning: previous definition of NotAuthorized was here
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:29: warning: already initialized constant Asana::Errors::Forbidden
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:29: warning: previous definition of Forbidden was here
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:38: warning: already initialized constant Asana::Errors::NotFound
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:38: warning: previous definition of NotFound was here
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:49: warning: already initialized constant Asana::Errors::ServerError
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:49: warning: previous definition of ServerError was here
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:65: warning: already initialized constant Asana::Errors::InvalidRequest
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:65: warning: previous definition of InvalidRequest was here
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:80: warning: already initialized constant Asana::Errors::RateLimitEnforced
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/errors.rb:80: warning: previous definition of RateLimitEnforced was here
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/version.rb:4: warning: already initialized constant Asana::VERSION
Oct 26 12:57:30 chat-server bundle[6057]: /nix/store/p5dbnb5d5mrqrqjw9k92v581b6p0p3q0-ruby2.2.3-p0-asana-0.4.0/lib/ruby/gems/2.2.3/gems/asana-0.4.0/lib/asana/version.rb:4: warning: previous definition of VERSION was here
Oct 26 12:57:34 chat-server bundle[6057]: Rails Error: Unable to access log file. Please ensure that /nix/store/6hvnar92zpdj88d5y1721kyx3dnaw1av-gitlab-8.12.6/share/gitlab/log/production.log exists and is writable (ie, make it writable for user and group: chmod 066
Oct 26 12:57:43 chat-server bundle[6057]: ** [Raven] Raven 2.0.2 configured not to capture errors.
Oct 26 12:57:44 chat-server /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/bin/unicorn[6057]: unlinking existing socket=/var/gitlab/state//tmp/sockets/gitlab.socket
Oct 26 12:57:44 chat-server /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/bin/unicorn[6057]: listening on addr=/var/gitlab/state//tmp/sockets/gitlab.socket fd=11
Oct 26 12:57:44 chat-server /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/bin/unicorn[6057]: worker=0 spawning...
Oct 26 12:57:44 chat-server /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/bin/unicorn[6100]: worker=0 ready
Oct 26 12:57:44 chat-server /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/bin/unicorn[6057]: worker=1 spawning...
Oct 26 12:57:44 chat-server /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/bin/unicorn[6103]: worker=1 ready
Oct 26 12:57:44 chat-server /nix/store/dp5rj3b6sqwb7q8jjkzh4is8h721m8pn-gitlab/lib/ruby/gems/2.2.3/bin/unicorn[6057]: master process ready
Oct 26 12:57:47 chat-server bundle[6057]: Started GET "/users/sign_in" for 10.140.1.118 at 2016-10-26 12:57:47 +0200
Oct 26 12:57:48 chat-server bundle[6057]: Processing by SessionsController#new as HTML
Oct 26 12:57:49 chat-server bundle[6057]: Completed 200 OK in 634ms (Views: 275.7ms | ActiveRecord: 61.5ms)
Oct 26 12:57:49 chat-server bundle[6057]: Started GET "/assets/application-fc596e7bbc989b689b94960672c0c4af5cb7a609cd2a9ac4e9b34bcf27f20456.js" for 10.140.1.118 at 2016-10-26 12:57:49 +0200
Oct 26 12:57:54 chat-server bundle[6057]: Started GET "/assets/application-090580f4d395c3be8b464f0f80eb22b9751c9c2390dae48dc9aac31d0207d27f.css" for 10.140.1.118 at 2016-10-26 12:57:53 +0200
Oct 26 12:57:54 chat-server bundle[6057]: Started GET "/assets/print-68eed6d8135d858318821e790e25da27b2b4b9b8dbb1993fa6765d8e2e3e16ee.css" for 10.140.1.118 at 2016-10-26 12:57:54 +0200
Oct 26 12:58:00 chat-server bundle[6057]: Started GET "/assets/favicon-075eba76312e8421991a0c1f89a89ee81678bcde72319dd3e8047e2a47cd3a42.ico" for 10.140.1.118 at 2016-10-26 12:58:00 +0200
Oct 26 12:58:00 chat-server bundle[6057]: Errno::EROFS (Read-only file system @ utime_internal - /nix/store/6hvnar92zpdj88d5y1721kyx3dnaw1av-gitlab-8.12.6/share/gitlab/tmp/cache/assets/sprockets/v3.0/4W/4WCUUPGXMHZpzGDcJaGX5GyXFodGVk4iLB6XZ8Bo0Ls.cache):
Oct 26 12:58:00 chat-server bundle[6057]:   lib/gitlab/request_profiler/middleware.rb:15:in `call'
Oct 26 12:58:00 chat-server bundle[6057]:   lib/gitlab/middleware/go.rb:16:in `call'
```

from `journalctl -u gitlab`. It happens on the first request, proxy_passed by nginx.
