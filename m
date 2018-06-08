From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issues building python36Packages.cython on hydra on aarch64
Date: Fri, 08 Jun 2018 10:44:26 +0000
Message-ID: <41673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41673
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is a follow-up issue on #41347 and #41453.

Since the tests was enabled for Cython the build has failed on aarch64. One of the first issues was that one test didn't work on that architecture. That test has now been excluded from the build while on that architecture.

The second issue is that it takes more than ten hours to run this build, even on Hydra: https://hydra.nixos.org/build/75636013

You can see my build logs from my RaspberryPi that took about 15.5 hours to run. But we hoped that Hydra would be quicker. But it appears that Hydra wasn't quick enough to crunch through this within ten hours.

### Steps to reproduce
Available on Hydra.

### How do we take this forward?
The situation is improved with #41453 since one can go and build Cython and get a working package. But it's still quite bad since it takes 15.5 hours to do so (in my case). And on top of that time one has to compile all the things that depends on Cython as well.

One solution would be to increase the timeout but I'm not sure if that's the right move. Like it was done in 537d14f4e2c8ef908641223bc80fe8e2bca74e90 or something.

Any opinions? @grahamc @FRidh @dotlambda mabye?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41673
