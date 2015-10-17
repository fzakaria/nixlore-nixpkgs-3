From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing doesn't work anymore on unstable-small
Date: Sat, 17 Oct 2015 08:36:13 +0000
Message-ID: <10431.c148895841@nixpkgs.nixlore.dev>
In-Reply-To: <10431@nixpkgs.nixlore.dev>
References: <10431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10431#issuecomment-148895841
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

root@subi:~# systemctl status syncthing -l
● syncthing.service - Syncthing service
   Loaded: loaded (/nix/store/gdrl33jqz93nvlby524xaiqg9pbsqss4-unit-syncthing.service/syncthing.service)
   Active: inactive (dead) since Sat 2015-10-17 10:34:52 CEST; 21s ago
  Process: 5285 ExecStart=/nix/store/naijwcnfhg5jzjs13q48q373sqh58pln-go1.4-syncthing-v0.11.25-bin/bin/syncthing -no-browser -home=/home/hyper/Desktop/Syncthing (code=exited, status=2)
 Main PID: 5285 (code=exited, status=2)

Oct 17 10:34:52 subi syncthing[5285]: /tmp/nix-build-go1.4-syncthing-v0.11.25.drv-0/go/src/github.com/syncthing/syncthing/lib/model/model.go:1001 +0x2ff
Oct 17 10:34:52 subi syncthing[5285]: created by github.com/syncthing/syncthing/lib/model.(_Model).AddConnection
Oct 17 10:34:52 subi syncthing[5285]: /tmp/nix-build-go1.4-syncthing-v0.11.25.drv-0/go/src/github.com/syncthing/syncthing/lib/model/model.go:951 +0x5c8
Oct 17 10:34:52 subi syncthing[5285]: goroutine 94 [select]:
Oct 17 10:34:52 subi syncthing[5285]: github.com/syncthing/syncthing/lib/events.(_Subscription).Poll(0xc208620020, 0xdf8475800, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, ...)
Oct 17 10:34:52 subi syncthing[5285]: /tmp/nix-build-go1.4-syncthing-v0.11.25.drv-0/go/src/github.com/syncthing/syncthing/lib/events/events.go:192 +0x3c3
Oct 17 10:34:52 subi syncthing[5285]: github.com/syncthing/syncthing/lib/model.sendIndexes(0x7f2bac7000f0, 0xc20b4c53d0, 0xc208132624, 0xc, 0xc2081364c0, 0xc20806ce60)
Oct 17 10:34:52 subi syncthing[5285]: /tmp/nix-build-go1.4-syncthing-v0.11.25.drv-0/go/src/github.com/syncthing/syncthing/lib/model/model.go:1012 +0x3d6
Oct 17 10:34:52 subi syncthing[5285]: created by github.com/syncthing/syncthing/lib/model.(*Model).AddConnection
Oct 17 10:34:52 subi syncthing[5285]: /tmp/nix-build-go1.4-syncthing-v0.11.25.drv-0/go/src/github.com/syncthing/syncthing/lib/model/model.go:951 +0x5c8
