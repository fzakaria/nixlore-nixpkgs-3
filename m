From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-configtool: patch paths to fcitx-remote
Date: Tue, 12 Nov 2019 13:32:01 +0000
Message-ID: <73272.c552894293@nixpkgs.nixlore.dev>
In-Reply-To: <73272@nixpkgs.nixlore.dev>
References: <73272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73272#issuecomment-552894293
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica Thanks for this explanation.

Just to make sure I understand this:

- `fcitx-configtool` needs to call `fcitx-remote` during runtime.
- The cmake stuff for `fcitx-configtool` assumes that `fcitx-remote` and `fcitx-configtool` will both exist in the same `bin/` directory?
- In nixpkgs, `fcitx-configtool` and `fcitx-remote` exist in different packages, so the `config.h.in` file needs to updated?

Here's a couple thoughts:

- Could you send a PR upstream (or open an issue), letting them know that the assumption that `fcitx-configtool` and `fcitx-remote` exist in the same directory is not a good assumption to make, and we would like more fine-tuned control to tell `fcitx-configtool` where `fcitx-remote` exists?
- It seems slightly dangerous to overwrite `exec_prefix`, since I imagine there could be some code in `fcitx-configtool` that looks for `fcitx-configtool` (or similar binaries) at `exec_prefix`.

I'd be fine merging this in given the following conditions:

- You send an issue/PR upstream explaining our situation.
- You link to the fcitx issue/PR in a comment in the derivation.
- You add a big warning/explanation in a comment for what is going on and why `exec_prefix` needs to be replaced.  Really just something similar to https://github.com/NixOS/nixpkgs/pull/73272#issuecomment-552867527.  When someone new comes along and takes a look at this `fcitx-configtool` derivation, I want it to be immediately obvious why `exec_prefix` is getting re-written.
