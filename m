From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Tue, 28 Feb 2017 00:48:30 +0000
Message-ID: <23074.c282905915@nixpkgs.nixlore.dev>
In-Reply-To: <23074@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#issuecomment-282905915
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like patching the shebang lines may be necessary after all; even with coreutils in propagatedBuildInputs there seems to be nothing at /usr/bin/env during checkPhase.
