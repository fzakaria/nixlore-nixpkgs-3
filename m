From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Mon, 03 Oct 2016 23:32:17 +0000
Message-ID: <19081.c251256745@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-251256745
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased the PR and added more commits.

### gdm 3.22 works

[Here's a gist](https://gist.github.com/groxxda/9628b117168c37393415fd67d5876d81) with some screenshots:
- sd-pre-login shows that before login, no X is running. GDM 3.22 defaults to wayland. This may pose problems for users that rely on special X config, so should change this?
- sd-post-login shows that after user `test` logged on, a X server is started on a new vt, running as user `test`.
- sd-post-login-tty2 shows the vt that is switched to after `test` logged in. It runs on a new vt
- sd-post-login-tty1 shows that gdm will stay on vt1 after `test` logged and wait for other logins

Our current xserver module system is not entirely compatible with this behavor. For example it allows the user to set the tty to a specific value. This is probably not appropriate for sessions with a display manager.

See https://github.com/NixOS/nixpkgs/pull/19081/commits/7d29e74d3efd23741d97671d19ec8f0fd15c4611 for the current dirty hack.

Again ping gnome maintainers @lethalman @DamienCassou
