From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.cleanTmpDir=true` removes files in /tmp too late
Date: Sun, 24 Sep 2017 16:17:53 +0000
Message-ID: <4825.c331720440@nixpkgs.nixlore.dev>
In-Reply-To: <4825@nixpkgs.nixlore.dev>
References: <4825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4825#issuecomment-331720440
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a draft of a possible fix here https://github.com/rvl/nixpkgs/commit/70383fc3d18dd3247e431ae15744dbca6021ce53 but I think we all agree it would be preferable to fix NixOps so that the NixOS systemd patch can be removed.

However I can't reproduce the problem. Here is my deployment:
```nix
{
  network.description = "Test #4825";

  testserver =
    { config, pkgs, ... }:
    {
      deployment.targetEnv = "virtualbox";
      deployment.virtualbox.memorySize = 1024; # megabytes
      deployment.virtualbox.headless = true;
      virtualisation.virtualbox.guest.enable = true;

      # deploy the test key
      deployment.keys.secret.text = "secret";

      # uses systemd-tmpfiles
      boot.cleanTmpDir = true;

      # reverses nixos patch to systemd
      systemd.services = {
        systemd-tmpfiles-setup.before = [ "sysinit.target" ];
        systemd-update-utmp.after = [ "systemd-tmpfiles-setup.service" ];
      };
    };
}
```
After deploying this and ssh'ing into testserver, I see that the test key is correctly installed. What would I need to do to trigger the nixops send-keys problem? @edolstra
