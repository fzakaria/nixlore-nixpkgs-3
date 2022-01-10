From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Socket path too long on macOS (regression)
Date: Mon, 10 Jan 2022 18:22:31 +0000
Message-ID: <84803.c1009203766@nixpkgs.nixlore.dev>
In-Reply-To: <84803@nixpkgs.nixlore.dev>
References: <84803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84803#issuecomment-1009203766
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into this now on `nixpkgs-unstable` at 8928525bd8b8 with `nix_2_3`.
```
running test tests/remote-store.sh... [FAIL]
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store
    + rm -rf /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store
    + mkdir /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store
    + rm -rf /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix
    + mkdir /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix
    + nix-store --init
    + clearProfiles
    + profiles=/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles
    + rm -rf /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles
    + startDaemon
    + rm -f /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/daemon-socket/socket
    + (( i = 0 ))
    + (( i < 30 ))
    + '[' -e /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/daemon-socket/socket ']'
    + sleep 1
    + nix-daemon
    + (( i++ ))
    + (( i < 30 ))
    + '[' -e /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/daemon-socket/socket ']'
    + break
    + pidDaemon=17659
    + trap 'kill -9 17659' EXIT
    + export NIX_REMOTE=daemon
    + NIX_REMOTE=daemon
    + storeCleared=1
    + /nix/store/b0q4wjdw6xwhfsqy8ab106cmhn5xrr8p-bash-5.1-p12/bin/bash ./user-envs.sh
    + '[' -z 1 ']'
    + clearProfiles
    + profiles=/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles
    + rm -rf /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles
    ++ nix-env -p /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test -q '*'
    ++ wc -l
    + test 0 -eq 0
    + mkdir -p /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/test-home
    + nix-env --switch-profile /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    ++ nix-env -f ./user-envs.nix -qa '*'
    ++ wc -l
    + test 6 -eq 6
    ++ nix-env -f ./user-envs.nix -qa --out-path --no-name '*'
    ++ grep foo-1.0
    + outPath10=/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    ++ nix-env -f ./user-envs.nix -qa --drv-path --no-name '*'
    ++ grep foo-1.0
    + drvPath10=/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/8hc223p44a3n1m7g770x31rfrbng1dl5-foo-1.0.drv
    + '[' -n /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0 -a -n /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/8hc223p44a3n1m7g770x31rfrbng1dl5-foo-1.0.drv ']'
    + nix-env -f ./user-envs.nix -qa '*' --description
    + grep -q silly
    + rm -rf /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/test-home/.nix-defexpr
    ++ pwd
    + ln -s /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-2.3.16/tests/user-envs.nix /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/test-home/.nix-defexpr
    + nix-env -qa '*' --description
    + grep -q silly
    + nix-env -qa '*' --system
    + grep -q x86_64-darwin
    + nix-env -i foo-1.0
    installing 'foo-1.0'
    these derivations will be built:
      /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/8hc223p44a3n1m7g770x31rfrbng1dl5-foo-1.0.drv
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/8hc223p44a3n1m7g770x31rfrbng1dl5-foo-1.0.drv'...
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/lc86vs51sdllj92vnfijp0idbfcz4ljq-user-environment.drv'...
    created 1 symlinks in user environment
    ++ nix-env -q '*'
    ++ wc -l
    + test 1 -eq 1
    + nix-env -q '*'
    + grep -q foo-1.0
    ++ /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test/bin/foo
    + test foo-1.0 = foo-1.0
    + nix-env -qc '*'
    + grep -q '< 2.0'
    + nix-env -qac '*'
    + grep -q '> 1.0'
    ++ nix-env -qab
    ++ wc -l
    + '[' 1 -eq 1 ']'
    + nix-env -qas
    + grep -q 'IP-  foo-1.0'
    + nix-env -qas
    + grep -q -- '---  bar-0.1'
    + nix-env --set-flag active false foo
    setting flag on 'foo-1.0'
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/n066q3il9mscl581c3pbdgzq8s2kswr9-user-environment.drv'...
    created 0 symlinks in user environment
    + '[' -e /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test/bin/foo ']'
    + nix-env --set-flag active true foo
    setting flag on 'foo-1.0'
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/zys0phbj5h59dyh38ca1ck6pbn3wam47-user-environment.drv'...
    created 1 symlinks in user environment
    + '[' -e /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test/bin/foo ']'
    ++ nix-env -q --out-path --no-name '*'
    ++ grep foo-1.0
    + outPath10_=/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    + echo 'foo-1.0 = /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0'
    foo-1.0 = /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    + '[' /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0 = /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0 ']'
    + nix-env -i foo-2.0pre1
    replacing old 'foo-1.0'
    installing 'foo-2.0pre1'
    these derivations will be built:
      /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/gfnlc873n04iv8ksvgas1gc18a58j1dw-foo-2.0pre1.drv
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/gfnlc873n04iv8ksvgas1gc18a58j1dw-foo-2.0pre1.drv'...
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/x63iazh5ibxn7lgp6qiqv6p3y87w49fi-user-environment.drv'...
    created 1 symlinks in user environment
    ++ nix-env -q '*'
    ++ wc -l
    + test 1 -eq 1
    + nix-env -q '*'
    + grep -q foo-2.0pre1
    ++ /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test/bin/foo
    + test foo-2.0pre1 = foo-2.0pre1
    + NIX_PATH=nixpkgs=./user-envs.nix:
    + nix-env -f '<nixpkgs>' -u foo
    upgrading 'foo-2.0pre1' to 'foo-2.0'
    these derivations will be built:
      /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/bn8by1jiwyfcw09w6inirgdg8jwsqc2p-foo-2.0.drv
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/bn8by1jiwyfcw09w6inirgdg8jwsqc2p-foo-2.0.drv'...
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/g4c7r2jvd4irhpnxa13lkphsd6c4wdxq-user-environment.drv'...
    created 1 symlinks in user environment
    ++ nix-env -q '*'
    ++ wc -l
    + test 1 -eq 1
    + nix-env -q '*'
    + grep -q foo-2.0
    ++ /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test/bin/foo
    + test foo-2.0 = foo-2.0
    ++ nix-env -q --out-path --no-name '*'
    ++ grep foo-2.0
    + outPath20=/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/v75s3pdvz95jmzr17slyjrymvjpvhz91-foo-2.0
    + test -n /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/v75s3pdvz95jmzr17slyjrymvjpvhz91-foo-2.0
    + nix-env -i bar-0.1
    installing 'bar-0.1'
    these derivations will be built:
      /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/w19h97g3aa0ay29r5g1llshz4kn4agyr-bar-0.1.drv
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/w19h97g3aa0ay29r5g1llshz4kn4agyr-bar-0.1.drv'...
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/gj3z4404k06i89k7ns9bpc4lwjlql8q7-user-environment.drv'...
    created 3 symlinks in user environment
    + nix-env -e foo
    uninstalling 'foo-2.0'
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/mkz3dk8kmqgibayx143qs97ixps5nqwr-user-environment.drv'...
    created 1 symlinks in user environment
    + nix-env -q '*'
    + grep -q foo
    + nix-env -q '*'
    + grep -q bar
    ++ nix-store -q --resolve /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    + oldGen=/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/dnxkd3kmcnnmddhddrpnamfrjjlnqd0l-user-environment
    + nix-env --rollback
    switching from generation 7 to 6
    ++ nix-store -q --resolve /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    + '[' /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/pi7f9i8hjz79v1bpwsvsch101vnbrjjw-user-environment '!=' /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/dnxkd3kmcnnmddhddrpnamfrjjlnqd0l-user-environment ']'
    + nix-env -q '*'
    + grep -q foo-2.0
    + nix-env -q '*'
    + grep -q bar
    + nix-env --rollback
    switching from generation 6 to 5
    + nix-env -q '*'
    + grep -q foo-2.0
    + nix-env -q '*'
    + grep -q bar
    + nix-env --list-generations
       1   2022-01-10 18:01:09
       2   2022-01-10 18:01:10
       3   2022-01-10 18:01:10
       4   2022-01-10 18:01:10
       5   2022-01-10 18:01:10   (current)
       6   2022-01-10 18:01:10
       7   2022-01-10 18:01:11
    ++ nix-env --list-generations
    ++ wc -l
    + test 7 -eq 7
    + nix-env -i foo
    replacing old 'foo-2.0'
    installing 'foo-2.0'
    + nix-env -i foo
    replacing old 'foo-2.0'
    installing 'foo-2.0'
    + nix-env --list-generations
       1   2022-01-10 18:01:09
       2   2022-01-10 18:01:10
       3   2022-01-10 18:01:10
       4   2022-01-10 18:01:10
       5   2022-01-10 18:01:10
       6   2022-01-10 18:01:10
       7   2022-01-10 18:01:11
       8   2022-01-10 18:01:11   (current)
    ++ nix-env --list-generations
    ++ wc -l
    + test 8 -eq 8
    + nix-env --switch-generation 7
    switching from generation 8 to 7
    ++ nix-store -q --resolve /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    + '[' /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/dnxkd3kmcnnmddhddrpnamfrjjlnqd0l-user-environment = /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/dnxkd3kmcnnmddhddrpnamfrjjlnqd0l-user-environment ']'
    + nix-env -i /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    installing 'foo-1.0'
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/nchvrv2mwjby589hackbd3fvgm008xiw-user-environment.drv'...
    created 3 symlinks in user environment
    + nix-env -q '*'
    + grep -q foo-1.0
    + nix-store -qR /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    + grep /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    + nix-store -q --referrers-closure /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    ++ nix-store -q --resolve /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    + grep /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/62101ph0v0w3sswnlsld15n06il4s1im-user-environment
    /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/62101ph0v0w3sswnlsld15n06il4s1im-user-environment
    ++ nix-store -q --deriver /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    + '[' /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/8hc223p44a3n1m7g770x31rfrbng1dl5-foo-1.0.drv = /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/8hc223p44a3n1m7g770x31rfrbng1dl5-foo-1.0.drv ']'
    + ln -sfn /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0/bin/foo /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/symlink
    + nix-env -e /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/symlink
    uninstalling 'foo-1.0'
    + nix-env -q '*'
    + grep -q foo
    + nix-store -qR /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    + grep /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    + nix-env -i /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/symlink
    installing 'foo-1.0'
    + nix-env -q '*'
    + grep -q foo
    + nix-env --delete-generations old
    removing generation 1
    removing generation 2
    removing generation 3
    removing generation 4
    removing generation 5
    removing generation 6
    removing generation 7
    removing generation 8
    removing generation 9
    removing generation 10
    + nix-collect-garbage
    finding garbage collector roots...
    deleting garbage...
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/a5l8r7vn20nxvkidgswc7pl7c469mii5-user-environment'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/gj3z4404k06i89k7ns9bpc4lwjlql8q7-user-environment.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/g4c7r2jvd4irhpnxa13lkphsd6c4wdxq-user-environment.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/hdy8wgwmhx7xznimmx1j0bbldfc3radl-user-environment'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/1b42zkz2ax9y7wwc1q7kydcgb1x6di41-env-manifest.nix'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/lc86vs51sdllj92vnfijp0idbfcz4ljq-user-environment.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/whrdf69w7mfc3qj3syvps8h39l1bdp9g-user-environment'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/bn8by1jiwyfcw09w6inirgdg8jwsqc2p-foo-2.0.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/8hc223p44a3n1m7g770x31rfrbng1dl5-foo-1.0.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/pi7f9i8hjz79v1bpwsvsch101vnbrjjw-user-environment'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/7fiq1x0xzxzr9kx75i0rhgfa1y0lgbhz-env-manifest.nix'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/v75s3pdvz95jmzr17slyjrymvjpvhz91-foo-2.0'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/0wm3ap40wwcpzli5h8xk5cshpia2ngnr-user-environment'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/zys0phbj5h59dyh38ca1ck6pbn3wam47-user-environment.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/3cmiaq0zi6pj7rrkldkd6j2f7rd6lgl5-env-manifest.nix'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/x63iazh5ibxn7lgp6qiqv6p3y87w49fi-user-environment.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/w19h97g3aa0ay29r5g1llshz4kn4agyr-bar-0.1.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/gfnlc873n04iv8ksvgas1gc18a58j1dw-foo-2.0pre1.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/n066q3il9mscl581c3pbdgzq8s2kswr9-user-environment.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/yk9xsw2vbkbbb8xqcq30rmv31qn7grg5-env-manifest.nix'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/mkz3dk8kmqgibayx143qs97ixps5nqwr-user-environment.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/3hgafxw3grprnr27drbc4hx5q97fqmlg-user-environment'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/kqmanpnaq5649kb8ipdh34xzll90c61v-env-manifest.nix'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/bw0qvwws2rvw0j41mymi2lqqqjjdib34-foo-2.0pre1'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/nchvrv2mwjby589hackbd3fvgm008xiw-user-environment.drv'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/djrfw8icx5w4j4s8jzyfax8d4mglwqhh-env-manifest.nix'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/dnxkd3kmcnnmddhddrpnamfrjjlnqd0l-user-environment'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/1cqmlykr5w9a1nn37kc7vbja12xjcj9y-env-manifest.nix'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/0sdfm67gkpi707nz9r7nskqccn4k47p6-user-envs.builder.sh'
    deleting '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/trash'
    deleting unused links...
    note: currently hard linking saves 0.00 MiB
    29 store paths deleted, 0.02 MiB freed
    + test -e /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    + '[' -e /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/v75s3pdvz95jmzr17slyjrymvjpvhz91-foo-2.0 ']'
    + nix-env -e '*'
    uninstalling 'foo-1.0'
    uninstalling 'bar-0.1'
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/8pcndfb3kv0yrjgmcddrdp0rkikxjk9d-user-environment.drv'...
    created 0 symlinks in user environment
    ++ nix-env -q '*'
    ++ wc -l
    + test 0 -eq 0
    + nix-env -i foo
    installing 'foo-2.0'
    these derivations will be built:
      /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/bn8by1jiwyfcw09w6inirgdg8jwsqc2p-foo-2.0.drv
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/bn8by1jiwyfcw09w6inirgdg8jwsqc2p-foo-2.0.drv'...
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/g4c7r2jvd4irhpnxa13lkphsd6c4wdxq-user-environment.drv'...
    created 1 symlinks in user environment
    ++ nix-env -q '*'
    ++ grep foo-
    ++ wc -l
    + test 1 -eq 1
    + nix-env -q '*'
    + grep -q foo-2.0
    + nix-env -e '*'
    uninstalling 'foo-2.0'
    + nix-env -i foo-1.0 foo-2.0
    installing 'foo-1.0'
    installing 'foo-2.0'
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/s3wjsqlipz6wgvl8ylw53igm0rc8dj6f-user-environment.drv'...
    error: packages '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/v75s3pdvz95jmzr17slyjrymvjpvhz91-foo-2.0/bin/foo' and '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0/bin/foo' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
    builder for '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/s3wjsqlipz6wgvl8ylw53igm0rc8dj6f-user-environment.drv' failed with exit code 1
    error: build of '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/s3wjsqlipz6wgvl8ylw53igm0rc8dj6f-user-environment.drv' failed
    + nix-env -e '*'
    + nix-env -i '*'
    installing 'bar-0.1.1'
    installing 'foo-2.0'
    these derivations will be built:
      /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/0y4pr61pyk0hflpahiqnfc8v4jmq1v5f-bar-0.1.1.drv
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/0y4pr61pyk0hflpahiqnfc8v4jmq1v5f-bar-0.1.1.drv'...
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/q1cjw9nz3d5yqbxzp8aqcfjjyclplnwl-user-environment.drv'...
    created 3 symlinks in user environment
    ++ nix-env -q '*'
    ++ wc -l
    + test 2 -eq 2
    + nix-env -q '*'
    + grep -q foo-2.0
    + nix-env -q '*'
    + grep -q bar-0.1.1
    + nix-env -e '*'
    uninstalling 'bar-0.1.1'
    uninstalling 'foo-2.0'
    + nix-env -i foo-0.1 foo-1.0
    installing 'foo-0.1'
    installing 'foo-1.0'
    these derivations will be built:
      /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/n4fv4dl005n7ca4mbddm2vyhvmqxqjh4-foo-0.1.drv
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/n4fv4dl005n7ca4mbddm2vyhvmqxqjh4-foo-0.1.drv'...
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/s4k9adh20bk8y8hnzps1vy6acv40w6iy-user-environment.drv'...
    created 2 symlinks in user environment
    ++ /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test/bin/foo
    + '[' foo-1.0 = foo-1.0 ']'
    + nix-env --set-flag priority 1 foo-0.1
    setting flag on 'foo-0.1'
    building '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/q494dq4acmzrj17ah4gqxv0rwdmay5nf-user-environment.drv'...
    created 2 symlinks in user environment
    ++ /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test/bin/foo
    + '[' foo-0.1 = foo-0.1 ']'
    + nix-env --set /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0
    ++ nix-store -q --resolve /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    + '[' /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0 = /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0 ']'
    + nix-env --set /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/8hc223p44a3n1m7g770x31rfrbng1dl5-foo-1.0.drv
    ++ nix-store -q --resolve /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles/test
    + '[' /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0 = /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store/rrx1wga4cbv56yiv3vivavqimf9jykp6-foo-1.0 ']'
    + nix-store --dump-db
    error: socket path '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/daemon-socket/socket' is too long
    + kill -9 17659
running test tests/export.sh... [PASS]
running test tests/export-graph.sh... [PASS]
running test tests/timeout.sh... [PASS]
running test tests/secure-drv-outputs.sh... [FAIL]
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store
    + rm -rf /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store
    + mkdir /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/store
    + rm -rf /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix
    + mkdir /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix
    + nix-store --init
    + clearProfiles
    + profiles=/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles
    + rm -rf /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/profiles
    + startDaemon
    + rm -f /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/daemon-socket/socket
    + (( i = 0 ))
    + (( i < 30 ))
    + '[' -e /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/daemon-socket/socket ']'
    + sleep 1
    + nix-daemon
    + (( i++ ))
    + (( i < 30 ))
    + '[' -e /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/daemon-socket/socket ']'
    + break
    + pidDaemon=18280
    + trap 'kill -9 18280' EXIT
    + export NIX_REMOTE=daemon
    + NIX_REMOTE=daemon
    +++ nix-instantiate ./secure-drv-outputs.nix -A good
    error: socket path '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/daemon-socket/socket' is too long
    (use '--show-trace' to show detailed location information)
    ++ nix-store -q
    + goodOut=
    ++ nix-instantiate ./secure-drv-outputs.nix -A bad
    error: socket path '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-nix-2.3.16.drv-0/nix-test/var/nix/daemon-socket/socket' is too long
    (use '--show-trace' to show detailed location information)
    + badDrv=
    + kill -9 18280
```
