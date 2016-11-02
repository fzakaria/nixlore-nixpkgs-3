From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qutebrowser: fix wrapper
Date: Wed, 02 Nov 2016 15:54:03 +0000
Message-ID: <20095.c257907923@nixpkgs.nixlore.dev>
In-Reply-To: <20095@nixpkgs.nixlore.dev>
References: <20095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20095#issuecomment-257907923
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is another one:
- `...qutebrowser-wrapped-wrapped-wrapped`

> Hm, what does ..qutebrowser-wrapped-wrapped contain for you?

before this PR changes:

```
#! /nix/store/cjsvvfvx39bs4qj097j253c8mb75cpw6-bash-4.3-p46/bin/bash -e
export PATH=/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/bin:/nix/store/ladipyfpv57lhmvmsxbbwl6wbaghgc6m-qutebrowser-0.8.2/bin:/nix/store/jza3h3vn4pdrszlm0mfwllzqhd0hjimd-python3.5-setuptools-26.1.1/bin:/nix/store/i9b0lydwhif3nqzaj382cyi9nswvyv22-python3.5-PyQt-5.6/bin:/nix/store/8f5j8frqrzadkf3s65wn14302vxmxhmy-python3.5-sip-4.18.1/bin:/nix/store/ymv1vpjkcf064z547v3gpn2cx70vzw38-python3.5-Pygments-2.1.3/bin:/nix/store/ri1am3b46fz4l9xkvhpx9igfh7v2qa7p-python3.5-docutils-0.12/bin:/nix/store/l7vi31rc2bb18sga1dvk4zxjpwrnp7nk-python3.5-cssutils-0.9.9/bin${PATH:+:}$PATH
exec -a "$0" /nix/store/ladipyfpv57lhmvmsxbbwl6wbaghgc6m-qutebrowser-0.8.2/bin/..qutebrowser-wrapped-wrapped "${extraFlagsArray[@]}" "$@"
```

Note: This is the latest nixos-unstable release fa4167c as master requires too much builds to test.
