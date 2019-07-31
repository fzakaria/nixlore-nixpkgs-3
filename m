From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab test and fresh deployments broken
Date: Wed, 31 Jul 2019 20:39:40 +0000
Message-ID: <65681.c517012120@nixpkgs.nixlore.dev>
In-Reply-To: <65681@nixpkgs.nixlore.dev>
References: <65681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65681#issuecomment-517012120
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/64550 was merged, I am also receiving an error that the systemd service pre-start script can't run the `rake db:migrate` command:
```
Jul 31 13:27:10 dev-gitlab1 sudo[145951]:     root : TTY=unknown ; PWD=/nix/store/yxnr6b0pfj8d6bin0j0biivpy82vj98n-gitlab-12.0.3/share/gitlab ; USER=gitlab ; COMMAND=/nix/store/27y164wm7ql6gkbl8262bi8ga3n4ni3c-gitlab-rake/bin/gitlab-rake db:migrate
Jul 31 13:27:10 dev-gitlab1 sudo[145951]: pam_unix(sudo:session): session opened for user gitlab by (uid=0)
Jul 31 13:27:14 dev-gitlab1 hvqbxl3719qszdng0xqqsayvf75hayb6-unit-script-gitlab-pre-start[145936]: /var/gitlab/state/config/application.rb:188: warning: already initialized constant Gitlab::Application::LOOSE_EE_APP_ASSETS
Jul 31 13:27:14 dev-gitlab1 hvqbxl3719qszdng0xqqsayvf75hayb6-unit-script-gitlab-pre-start[145936]: /nix/store/yxnr6b0pfj8d6bin0j0biivpy82vj98n-gitlab-12.0.3/share/gitlab/config/application.rb:188: warning: previous definition of LOOSE_EE_APP_ASSETS was here
Jul 31 13:27:14 dev-gitlab1 hvqbxl3719qszdng0xqqsayvf75hayb6-unit-script-gitlab-pre-start[145936]: rake aborted!
```

It is referencing two copies of the same application config file, in both the nix store and `/var/gitlab/state/config`.  It also seems to be caused by the changes in either https://github.com/NixOS/nixpkgs/pull/64550/commits/783c2f61066ff25718df39f4b5d4ef1193ed86d9 or https://github.com/NixOS/nixpkgs/pull/64550/commits/52fd300b8cce730e50a8afd9dd3de655df1c8af6.
