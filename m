From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.libvirtd: Remove `--verbose` argument
Date: Wed, 29 Apr 2015 17:22:12 +0000
Message-ID: <7630.c97510595@nixpkgs.nixlore.dev>
In-Reply-To: <7630@nixpkgs.nixlore.dev>
References: <7630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7630#issuecomment-97510595
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's much better with this PR, but strangely, even this is not enough, as sometimes (e.g. when doing `nixos-rebuild switch`) I'm still getting a bunch of:

```
Apr 29 19:17:40 wizylap .libvirtd-wrapp[6874]: EVENT_POLL_DISPATCH_HANDLE: watch=6 events=1
Apr 29 19:17:40 wizylap .libvirtd-wrapp[3674]: EVENT_POLL_DISPATCH_HANDLE: watch=6 events=1
Apr 29 19:17:40 wizylap .libvirtd-wrapp[10640]: EVENT_POLL_DISPATCH_HANDLE: watch=6 events=1
Apr 29 19:17:40 wizylap .libvirtd-wrapp[13402]: EVENT_POLL_DISPATCH_HANDLE: watch=6 events=1
Apr 29 19:17:40 wizylap .libvirtd-wrapp[3674]: EVENT_POLL_RUN: nhandles=8 timeout=-1
Apr 29 19:17:40 wizylap .libvirtd-wrapp[6874]: EVENT_POLL_RUN: nhandles=8 timeout=-1
Apr 29 19:17:40 wizylap .libvirtd-wrapp[10640]: EVENT_POLL_RUN: nhandles=8 timeout=-1
Apr 29 19:17:40 wizylap .libvirtd-wrapp[13402]: EVENT_POLL_RUN: nhandles=8 timeout=-1
Apr 29 19:17:41 wizylap .libvirtd-wrapp[10640]: EVENT_POLL_DISPATCH_HANDLE: watch=7 events=1
Apr 29 19:17:41 wizylap .libvirtd-wrapp[13402]: EVENT_POLL_DISPATCH_HANDLE: watch=7 events=1
Apr 29 19:17:41 wizylap .libvirtd-wrapp[3674]: EVENT_POLL_DISPATCH_HANDLE: watch=7 events=1
Apr 29 19:17:41 wizylap .libvirtd-wrapp[13402]: EVENT_POLL_RUN: nhandles=8 timeout=-1
```
