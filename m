From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Thu, 26 Nov 2015 17:33:57 +0000
Message-ID: <11279.c159964976@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-159964976
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched the implicit dependency from `--build-host ==> --target-host` to `--target-host ==> --build-host`. In other words, if `--build-host` is not set, it will get the value of `--target-host`. I think that feels more natural.

Also, build results are now always copied to the target. So if you do `nixos-rebuild --build-host myhost build` the build results will end up on the local machine in the end. The behavior is in line with how a local-only build behaves (but that particular use case is ofc already served today by the remote build hook).
