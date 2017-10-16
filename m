From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Mon, 16 Oct 2017 09:13:18 +0000
Message-ID: <30434.c336827674@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-336827674
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About single process: this seems to be a bug in our Bazel package then, I'll look at this later.

About your setup: do you use single-user or multi-user Nix?

Try to build it with `--keep-failed` and poke around in the build directory. Let's start with `ldd path/to/failed/binary`...

EDIT: `patchelf --print-rpath path/to/failed/binary` will also be interesting.
