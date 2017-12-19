From: "mrkgnao" <mrkgnao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nvidiaBeta drivers (collision)
Date: Tue, 19 Dec 2017 02:14:02 +0000
Message-ID: <32792.c352618712@nixpkgs.nixlore.dev>
In-Reply-To: <32792@nixpkgs.nixlore.dev>
References: <32792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32792#issuecomment-352618712
X-GitHub-Login: mrkgnao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: I didn't have success with that (X refused to start with `bumblebee.driver = "nvidia"` and the `videoDrivers` line removed). My laptop is very similar to that in https://github.com/NixOS/nixpkgs/issues/24711, and I'm getting the same "No devices detected" errors in the X log as in that issue.

Eventually, I just removed my `bumblebee` config and set `videoDrivers = [ "intel" "nvidiaBeta" ]`, and everything seems to be working now. I also moved my entire system to `unstable`, which might be another factor.
