From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: guideline/hints for module style
Date: Wed, 14 Sep 2016 19:45:41 +0000
Message-ID: <18603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18603
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm interested in writing more modules for NixOS and making it easier for others to do so also. I have a few that I use internally that may be of use to the community but they currently do some things that appear to be against NixOS best practices. The trouble is, I'm having a hard time finding a list of those practices.

I'd be happy to submit a PR for https://nixos.org/nixos/manual/index.html#sec-writing-modules to give some more guidance about what code should and shouldn't do if there are any current recommendations. 

Some things I've picked up that I think should be included but are up for discussion:
- `environment.systemPackages` should not be included in a server module
- referencing files from a package, triggering `import-from-derivation`, is possible, but shunned. A comment in nixpkgs states it being controversial but no documentation pointers mentioning why.
- mention `defaultText`

Questions:
- What should a module do? A network service isn't useful unless the firewall is open. Should the module add it to the allowed ports? Should there be a separate option to open the firewall that's disabled by default?  Similar for strongly recommended suggestions options like the swappiness sysctl.
- For services that have overly verbose config files, should that be contained in the module? Or should the user supply it.
### Steps to reproduce

n/a
## Technical details

n/a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18603
