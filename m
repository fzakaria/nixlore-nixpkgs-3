From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Wed, 28 Dec 2016 03:13:46 +0000
Message-ID: <21416.c269418840@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269418840
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolved the `os::Shell::name` problem by replacing `"sh"` with `"/bin/sh"`. Now the master and agent both run without crashing.

I'm still adapting @kamilchm's tests, as I'm running into issues with the "docker" containerizer (it *really* wants to connect to the internet to fetch the test image, despite having already `docker load`ed the image...). I'm going to try switching to the "mesos" containerizer and point the agent at a directory containing the test image(s) via `--docker_registry`.
