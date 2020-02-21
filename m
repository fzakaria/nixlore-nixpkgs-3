From: "shurrman" <shurrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script snippet "nix" failed
Date: Fri, 21 Feb 2020 10:22:05 +0000
Message-ID: <72372.c589592174@nixpkgs.nixlore.dev>
In-Reply-To: <72372@nixpkgs.nixlore.dev>
References: <72372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72372#issuecomment-589592174
X-GitHub-Login: shurrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually tried to disable both services restarting/reloading, did not help (I actually use NixOps to deploy 19.09 to AWS EC2 running NixOS 19.09 AMI)
`  /* systemd.services.nix = {
    reloadIfChanged = false;
    restartIfChanged = false;
    stopIfChanged = false;
  };

  systemd.services.nix-daemon = {
    reloadIfChanged = false;
    restartIfChanged = false;
    stopIfChanged = false;
  }; */

`
