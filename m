From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add -p to mkdir in build-fhs-chrootenv to prevent error if directory exists
Date: Thu, 15 May 2014 06:44:16 +0000
Message-ID: <2650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2650
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'init' command for an FHS chroot environment tries to create an /etc/fonts directory. This fails if it exists and the rest of the init command doesn't run. This results in the /tmp and /root directories not being created which causes failure in an FHS environment I use.

The fix here uses '-p' on 'mkdir' which prevents the script from bailing out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2650
base-commit: 4be7e939a055f835d441b0891313e071d94e2e71
