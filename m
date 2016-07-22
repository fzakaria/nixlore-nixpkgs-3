From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated hostapd to v2.5
Date: Fri, 22 Jul 2016 09:17:08 +0000
Message-ID: <17164.c234495670@nixpkgs.nixlore.dev>
In-Reply-To: <17164@nixpkgs.nixlore.dev>
References: <17164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17164#issuecomment-234495670
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome!

The update itself looks fine. We tend to name our commits like "foo: 1.0 -> 1.1". About tests:
- Enable `nix.useChroot` in your NixOS configuration, rebuild and if the package still builds after that things are okay. Most likely they will.
- You have already built the package on NixOS AFAIU, so you can tick off the box.
- Run the command `nix-shell -p nox --run "nox-review wip --against HEAD~1"` on this branch -- it's almost like an advised one but will run tests between current state and HEAD~1 instead of HEAD.
- You have already tested how the binary runs by testing hostapd itself, so you may tick the box.
- `CONTRIBUTING.md`'s two main points are:
  - You agree to license your work under MIT-like license.
  - You name your commit like in my example.
