From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Tue, 14 Jan 2020 12:45:22 +0000
Message-ID: <77632.c574157171@nixpkgs.nixlore.dev>
In-Reply-To: <77632@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#issuecomment-574157171
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libuv fails on 1 test (was on [1eed714](https://github.com/NixOS/nixpkgs/pull/77632/commits/1eed714b2bbc1d6ed85dc06894d05d8a8b7493f2)):
```
not ok 42 - fs_event_error_reporting
# exit code 11
# Output from process `fs_event_error_reporting`:
# 2020-01-14 12:38 run-tests[62081] (FSEvents.framework) FSEventStreamStart: register_with_server: ERROR: f2d_register_rpc() => (null) (-21)
```
