From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sun, 31 Mar 2019 04:44:36 +0000
Message-ID: <58147.c478311660@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478311660
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now building and ready for review @Profpatsch @mboes Got there in the end!

Please see @uri-canva comment about thoughts of doing `0.22 -> 0.23.2` first. I don't mind if that is done first. I don't see too much benefit in sticking to an old Bazel for very long, so we should get this one merged shortly after if possible.

See below table for how I've tested this derivation on local Darwin and Linux. I'm confident that it will work on Hydra now. Linux should work on Ofborg and Hydra. Darwin might fail on Ofborg, but should succeed on Hydra given the testing that I've done.

| Status            | OS                  | sandbox       | Notes                                                                         |
| ------------- | ------------- |-------------|------------------------------------------------- |
| ✅                  | Linux              | false             | single-user Nix 2.2.1 on privileged debian:jessie |
| ✅                  | Linux              | true              | single-user Nix 2.2.1 on privileged debian:jessie |
| ✅                  | Darwin           | false             | sandbox = false                                                     |
| ✅                  | Darwin           | true              | sandbox = true
extra-sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /usr/lib|
