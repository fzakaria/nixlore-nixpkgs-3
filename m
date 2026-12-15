From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 19.5.10 -> 19.6.4
Date: Tue, 15 Dec 2026 18:45:04 +0000
Message-ID: <602647.r6357883763@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647#pullrequestreview-6357883763
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215184504.26UrKo1xciDRAnMq9qhp-z20vTc2HijQoFjs7QrC8hA@z>

Changes requested.

This doesn't work. `nix-build nixosTests.gitlab.gitlab`:
```
vm-test-run-gitlab> gitlab # [    5.345961] a1f3fwijj8ygbwa0wvx3ll30n4m5vdy6-gitlab-config[1155]: /nix/store/a1f3fwijj8ygbwa0wvx3ll30n4m5vdy6-gitlab-config: line 17: /nix/store/jmb420zsyfl6ckk82cc5ladr31rd5sii-gitlab-shell-14.61.0/support/make_necessary_dirs: Is a directory
vm-test-run-gitlab> gitlab # [    5.346307] systemd[1]: gitlab-config.service: Main process exited, code=exited, status=126/n/a
vm-test-run-gitlab> gitlab # [    5.346565] systemd[1]: gitlab-config.service: Failed with result 'exit-code'.
vm-test-run-gitlab> gitlab # [    5.346782] systemd[1]: Failed to start gitlab-config.service.
vm-test-run-gitlab> gitlab # [    5.347024] systemd[1]: Dependency failed for gitaly.service.
vm-test-run-gitlab> gitlab # [    5.347195] systemd[1]: gitaly.service: Job gitaly.service/start failed with result 'dependency'.
vm-test-run-gitlab> gitlab # [    5.347393] systemd[1]: Dependency failed for gitlab.service.
vm-test-run-gitlab> gitlab # [    5.347585] systemd[1]: Dependency failed for Common target for all GitLab services..
vm-test-run-gitlab> gitlab # [    5.347782] systemd[1]: gitlab.target: Job gitlab.target/start failed with result 'dependency'.
vm-test-run-gitlab> gitlab # [    5.347992] systemd[1]: Dependency failed for GitLab static pages daemon.
vm-test-run-gitlab> gitlab # [    5.348242] systemd[1]: gitlab-pages.service: Job gitlab-pages.service/start failed with result 'dependency'.
vm-test-run-gitlab> gitlab # [    5.348600] systemd[1]: gitlab.service: Job gitlab.service/start failed with result 'dependency'.
vm-test-run-gitlab> gitlab # [    5.348859] systemd[1]: Dependency failed for gitlab-db-config.service.
vm-test-run-gitlab> gitlab # [    5.349176] systemd[1]: Dependency failed for gitlab-sidekiq.service.
vm-test-run-gitlab> gitlab # [    5.349435] systemd[1]: gitlab-sidekiq.service: Job gitlab-sidekiq.service/start failed with result 'dependency'.
vm-test-run-gitlab> gitlab # [    5.349615] systemd[1]: gitlab-db-config.service: Job gitlab-db-config.service/start failed with result 'dependency'.
vm-test-run-gitlab> gitlab # [    5.349798] systemd[1]: Dependency failed for GitLab incoming mail daemon.
vm-test-run-gitlab> gitlab # [    5.349992] systemd[1]: gitlab-mailroom.service: Job gitlab-mailroom.service/start failed with result 'dependency'.
vm-test-run-gitlab> gitlab # [    5.350220] systemd[1]: gitlab-config.service: Consumed 503ms CPU time over 903ms wall clock time, 196.9M memory peak, 17.3M read from disk.
```

I'm also quite suprised how fast `gitlab-assets` now builds and want to investigate further if this an optimization of GitLab or if we miss something.
