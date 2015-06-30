From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems trying to fix tvheadend build on hydra
Date: Tue, 30 Jun 2015 08:52:37 +0000
Message-ID: <8570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8570
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I got a mail from hydra saying that tvheadend failed building. Looking at the build results on the hydra page ([x86_64-linux build](http://hydra.nixos.org/build/23343173) and [i686-linux build](http://hydra.nixos.org/build/23339387)) , I don't see the possibility to view the build log to actually know what went wrong. Have I missed something? I think such a feature would make it faster to know what went wrong in build failures.

I then tried to reproduce the build locally by using the "Reproduce locally" feature in the Actions tab. The script hydra however looks faulty in that nothing happens in the "fetch the inputs" phase in the script. Looking at the template in https://github.com/NixOS/hydra/blob/master/src/root/reproduce.tt, a bug must have occurred in generating the script.

Another question: I want to have the tvheadend package available in one of the nix channels. When and how is commits in nixpkgs/master merged into nixpkgs-channels/nixos-unstable?

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8570
