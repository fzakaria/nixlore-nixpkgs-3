From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add awk as a default tool for Bazel shell commands.
Date: Mon, 19 Nov 2018 19:17:48 +0000
Message-ID: <50765.c440009735@nixpkgs.nixlore.dev>
In-Reply-To: <50765@nixpkgs.nixlore.dev>
References: <50765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50765#issuecomment-440009735
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I don't think so. The rule actions are not meant to depend on just anything that happens to be found on the `PATH`. That would make the build less hermetic and hurt reproducibility. Upstream Bazel has a hardcoded `PATH=/bin:/usr/bin` for its "strict" action environment. That's pretty much the empty environment on NixOS, so in Nixpkgs we also hardcode a `PATH`, just a different one. Unlike in upstream Bazel, we can enforce that our special chosen hardcoded value only exposes a core set of utilities assumed to be universally available.
