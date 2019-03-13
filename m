From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Wed, 13 Mar 2019 19:15:30 +0000
Message-ID: <57477.c472566446@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-472566446
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another (general) approach to debugging evaluation times would be to add a flamegraph output to nix itself. Because apart from very simple counters we have no way to debug the evaluation as far as I’m aware of.

The [bazel build system](https://bazel.build) has an [option to debug their evaluator by outputting the flamegraph format](https://docs.bazel.build/versions/0.23.0/skylark/performance.html#json-profile) that can be read by the Chromium devtools (and so probably also firebug). We should add the same.
