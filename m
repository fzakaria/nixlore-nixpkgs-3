From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Sat, 12 Dec 2015 12:17:54 +0000
Message-ID: <2079.c164145310@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-164145310
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that a 'light' version which throws away the current linux entirely and installs nixos with a desired configuration on the current partition layout is also desirable. Steps:
1. Get root access to system
2. Install temporary nixos under `/nixosconvert`. It should also get the desired configuration, which should fit the current partition layout and system.
3. Install nixos boot loader that bind mounts `/nixosconvert` to `/`
4. Reboot
5. Nixos converter system boots, mounts original root, clears it out except desired directories, and installs nixos on it. Boot loader gets overwritten with proper configuration
6. Reboot, welcome to your new NixOS.

I believe there was support for bind mounting in the initrd but it was taken out, not sure.

Other than that, this needs the nixos installer image (doesn't even need to be nixos itself) and a service that runs the install with the desired configuration, rebooting afterwards.

Thoughts?
