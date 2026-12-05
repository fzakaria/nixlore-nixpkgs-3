From: "jhakonen" <jhakonen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks-org: init at 15.15
Date: Sat, 05 Dec 2026 18:18:10 +0000
Message-ID: <518221.c7443006385@nixpkgs.nixlore.dev>
In-Reply-To: <518221@nixpkgs.nixlore.dev>
References: <518221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518221#issuecomment-7443006385
X-GitHub-Login: jhakonen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205181810.DXFsbqBGdbPdbbKXau8AfNYacv5Oi7ahj7Gk8ynC9gI@z>

I patched unstable with this PR but looks like the package is not building for me, patchelf is failing to errors:
```
       > error: auto-patchelf could not satisfy dependency libgio-2.0.so.0 wanted by /nix/store/8pz20yjmb3nlq1d2r1cl6hpay2midj7y-tasks-org-15.13.0/lib/runtime/lib/libnucleus_notification_linux.so
       > error: auto-patchelf could not satisfy dependency libgobject-2.0.so.0 wanted by /nix/store/8pz20yjmb3nlq1d2r1cl6hpay2midj7y-tasks-org-15.13.0/lib/runtime/lib/libnucleus_notification_linux.so
       > error: auto-patchelf could not satisfy dependency libglib-2.0.so.0 wanted by /nix/store/8pz20yjmb3nlq1d2r1cl6hpay2midj7y-tasks-org-15.13.0/lib/runtime/lib/libnucleus_notification_linux.so
       > error: auto-patchelf could not satisfy dependency libxkbcommon.so.0 wanted by /nix/store/8pz20yjmb3nlq1d2r1cl6hpay2midj7y-tasks-org-15.13.0/lib/runtime/lib/libawt_wlawt.so
```
Adding `glib` and `libxkbcommon` to `buildInputs` fixes those and the package then installs, and works.

Thank you for the package :)
