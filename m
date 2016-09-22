From: "kvz" <kvz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Riak needs to write to `~/.erlang.cookie` but it's immutable
Date: Thu, 22 Sep 2016 20:44:13 +0000
Message-ID: <18852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18852
X-GitHub-Login: kvz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a continuation of my comment over at https://github.com/NixOS/nixpkgs/issues/18358#issuecomment-249015126. LnL and jaym on IRC prompted me to create a new issue.

As we're unable to change the Erlang cookie path (`~/.erlang.cookie`), it might be better to make Riak's data dir its homedir, which is writable. I'm unsure if we should add `environment.HOME = "${cfg.dataDir}"` to the service, or made that the `riak` user's an actual homedir. I suppose the latter would also allow scripts to run as this user, but that might not be required/desired.
### Steps to reproduce
- Install the Riak drv from the latest unstable
- `sudo -EHu riak riak-admin security enable` (this would show the error)
## Technical details
- System: NixOS: `17.03.git.2b0eace (Gorilla)`
- Nix version: `nix-env (Nix) 1.11.4`
- Nixpkgs version: `"17.03.git.2b0eaceM"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18852
