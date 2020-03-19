From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] texworks: fix qt build
Date: Thu, 19 Mar 2020 19:07:23 +0000
Message-ID: <82917.c601363355@nixpkgs.nixlore.dev>
In-Reply-To: <82917@nixpkgs.nixlore.dev>
References: <82917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82917#issuecomment-601363355
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previous behavior:
```
[12:06:35] jon@jon-desktop /home/jon/projects/nixpkgs (release-20.03)
$ ./result/bin/texworks
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
PR behavior:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-82917-2]$ ./results/texworks/bin/texworks
# opens successfully
```
