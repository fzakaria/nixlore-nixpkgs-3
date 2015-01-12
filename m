From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Poor signal-to-noise ratio in nix build log
Date: Mon, 12 Jan 2015 04:56:33 +0000
Message-ID: <5723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5723
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This all falls under the nix usability umbrella, but it would be nice if by default most packages hid command output unless something went wrong, only giving me high-level feedback unless I asked for more verbosity. The log output currently makes it almost impossible to figure out what's going on unless you use search functionality to skip over all the noise.

I imagine fixing this would amount to wrapping the calls to the various `*phase` values in buffering wrappers that save their subprocess output but discard it if there are no errors (or write it to a log file). Not sure if some people like seeing all that output, but it doesn't seem like a great default.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5723
