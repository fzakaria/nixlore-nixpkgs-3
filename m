From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: changes to socket units don't restart
Date: Sun, 28 Nov 2021 19:58:21 +0000
Message-ID: <74899.c981142430@nixpkgs.nixlore.dev>
In-Reply-To: <74899@nixpkgs.nixlore.dev>
References: <74899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74899#issuecomment-981142430
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some quick notes:
- IIRC the problem with restarting socket units was that the corresponding services will be restarted as well and options like `systemd.services.<name>.stopIfChanged` won't be respected (edit: not quite sure anymore if that's true, I'd need to re-check)
  - Possible solutions/workarounds
    - Propagate `stopIfChanged`, etc. from services to the socket units (but probably too difficult to get right)
    - Try to analyze Nixpkgs and apply the same settings to the socket units (likely too much work)
- A NixOS VM test would help to catch such issues: #146809
- For the next iteration of #141192:
  - Try to split the PR up into smaller PRs, if possible (I didn't have time for a closer look yet)
  - Try to make the restarting of socket units opt-in for now (via a env variable or flag)
  - **Introduce a flag / env variable to restart all systemd units, even if they didn't change** (I thing we'll really need that option for proper testing)
    - This should be incredibly useful for testing/reproducing as a `nixos-rebuild switch` normally depends on the last system state in that regard
  - Test the PR with Sway
