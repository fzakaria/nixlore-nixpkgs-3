From: "jrobinson-uk" <jrobinson-uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab fails to start after 2682ba6 "update rubygems version" on 17.09
Date: Wed, 28 Mar 2018 19:25:31 +0000
Message-ID: <36306.c377006292@nixpkgs.nixlore.dev>
In-Reply-To: <36306@nixpkgs.nixlore.dev>
References: <36306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36306#issuecomment-377006292
X-GitHub-Login: jrobinson-uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @t184256 that moved be on, service partially starts (get a 502 when visiting 127.0.0.1) seems the sidekiq service still doesn't want to run:
```
Mar 28 20:16:32 Laptop bundle[10585]: /nix/store/xfv934qy1a0sg4gdc4kr7i3j7idq5s1f-gitlab-env-10.3.4/lib/ruby/gems/2.3.0/gems/activesupport-4.2.10/lib/active_support/dependencies.rb:274:in `require'
Mar 28 20:16:32 Laptop bundle[10585]: /nix/store/xfv934qy1a0sg4gdc4kr7i3j7idq5s1f-gitlab-env-10.3.4/lib/ruby/gems/2.3.0/gems/activesupport-4.2.10/lib/active_support/dependencies.rb:274:in `block in
Mar 28 20:16:32 Laptop bundle[10585]: /nix/store/xfv934qy1a0sg4gdc4kr7i3j7idq5s1f-gitlab-env-10.3.4/lib/ruby/gems/2.3.0/gems/activesupport-4.2.10/lib/active_support/dependencies.rb:240:in `load_dep
Mar 28 20:16:32 Laptop bundle[10585]: /nix/store/xfv934qy1a0sg4gdc4kr7i3j7idq5s1f-gitlab-env-10.3.4/lib/ruby/gems/2.3.0/gems/activesupport-4.2.10/lib/active_support/dependencies.rb:274:in `require'
Mar 28 20:16:32 Laptop bundle[10585]: /nix/store/3j4phk3k82444wfgcd0vi841ka5f3p8y-ruby2.3.6-sidekiq-5.0.4/lib/ruby/gems/2.3.0/gems/sidekiq-5.0.4/lib/sidekiq/cli.rb:254:in `boot_system'
Mar 28 20:16:32 Laptop bundle[10585]: /nix/store/3j4phk3k82444wfgcd0vi841ka5f3p8y-ruby2.3.6-sidekiq-5.0.4/lib/ruby/gems/2.3.0/gems/sidekiq-5.0.4/lib/sidekiq/cli.rb:54:in `run'
Mar 28 20:16:32 Laptop bundle[10585]: /nix/store/xfv934qy1a0sg4gdc4kr7i3j7idq5s1f-gitlab-env-10.3.4/lib/ruby/gems/2.3.0/gems/sidekiq-5.0.4/bin/sidekiq:12:in `<top (required)>'
Mar 28 20:16:32 Laptop bundle[10585]: /nix/store/xfv934qy1a0sg4gdc4kr7i3j7idq5s1f-gitlab-env-10.3.4/lib/ruby/gems/2.3.0/bin/sidekiq:23:in `load'
Mar 28 20:16:32 Laptop bundle[10585]: /nix/store/xfv934qy1a0sg4gdc4kr7i3j7idq5s1f-gitlab-env-10.3.4/lib/ruby/gems/2.3.0/bin/sidekiq:23:in `<main>'
Mar 28 20:16:32 Laptop systemd[1]: gitlab.service: Service hold-off time over, scheduling restart.
Mar 28 20:16:32 Laptop systemd[1]: gitlab-sidekiq.service: Main process exited, code=exited, status=1/FAILURE
Mar 28 20:16:32 Laptop systemd[1]: Stopped gitlab-sidekiq.service.
-- Subject: Unit gitlab-sidekiq.service has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit gitlab-sidekiq.service has finished shutting down.
Mar 28 20:16:32 Laptop systemd[1]: gitlab-sidekiq.service: Unit entered failed state.
Mar 28 20:16:32 Laptop systemd[1]: gitlab-sidekiq.service: Failed with result 'exit-code'.
Mar 28 20:16:32 Laptop systemd[1]: Stopped gitlab.service.
-- Subject: Unit gitlab.service has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit gitlab.service has finished shutting down.
Mar 28 20:16:32 Laptop systemd[1]: Starting gitlab.service...
-- Subject: Unit gitlab.service has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit gitlab.service has begun starting up.
Mar 28 20:16:32 Laptop gitlab-pre-start[10604]: mkdir -p /var/gitlab/state/home/.ssh: OK
Mar 28 20:16:32 Laptop gitlab-pre-start[10604]: chmod 700 /var/gitlab/state/home/.ssh: OK
Mar 28 20:16:32 Laptop sudo[10642]:     root : TTY=unknown ; PWD=/nix/store/r74prp8iv47hb4gbjh04c5vzlx89a1am-gitlab-10.3.4/share/gitlab ; USER=postgres ; COMMAND=/nix/store/k66dgviqm7jp9j3332d159wb
Mar 28 20:16:32 Laptop sudo[10642]: pam_unix(sudo:session): session opened for user postgres by (uid=0)
Mar 28 20:16:32 Laptop gitlab-pre-start[10604]: NOTICE:  extension "pg_trgm" already exists, skipping
Mar 28 20:16:32 Laptop gitlab-pre-start[10604]: CREATE EXTENSION
Mar 28 20:16:32 Laptop sudo[10642]: pam_unix(sudo:session): session closed for user postgres
Mar 28 20:16:32 Laptop systemd[1]: gitlab-sidekiq.service: Service hold-off time over, scheduling restart.
Mar 28 20:16:32 Laptop systemd[1]: Stopped gitlab-sidekiq.service.
-- Subject: Unit gitlab-sidekiq.service has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit gitlab-sidekiq.service has finished shutting down.
Mar 28 20:16:32 Laptop systemd[1]: Started gitlab-sidekiq.service.
-- Subject: Unit gitlab-sidekiq.service has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit gitlab-sidekiq.service has finished starting up.
-- 
-- The start-up result is done.

```
