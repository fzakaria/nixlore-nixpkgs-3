From: "GlennS" <GlennS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Change journalbeat and heartbeat to use attrs for their extraConfig?
Date: Tue, 26 Feb 2019 02:36:19 +0000
Message-ID: <56394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56394
X-GitHub-Login: GlennS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`services.heartbeat.extraConfig` and `services.journalbeat.extraConfig` are currently strings. The default config files are YAML files built with string interpolation.

I'd like to suggest using builtins.toJSON to generate the config instead, and change the type of extraConfig to `attrs`.

Edit: this works because JSON is a subset of YAML (which may seem surprising).

The benefit here is that it would be easier to manipulate the configuration using the Nix language. My particular use case is that I would look to use `map` to define a large number of similar heartbeat monitors.

The downside would be that it would break people's existing service configuration.

I can create a pull request for this if it would be likely to be accepted?

### Steps to reproduce

N/A

## Technical details

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56394
