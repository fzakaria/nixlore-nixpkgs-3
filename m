From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Thu, 28 Mar 2019 16:57:57 +0000
Message-ID: <58464.c477683054@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#issuecomment-477683054
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. I'm still stuck on the last line of the log which reminds the same: ` handlers.py[DEBUG]: finish: init-network: FAIL: searching for network datasources`. I'm not an expert, but the previous lines make me think the /etc/hosts issue is non-fatal: `util.py[WARNING]: Running module update_etc_hosts (<module 'cloudinit.config.cc_update_etc_hosts' from '/nix/store/lfb4vx0fl1v2n30hs79bsy5pwfk622ip-cloud-init-0.7.9/lib/python2.7/site-packages/cloudinit/config/cc_update_etc_hosts.pyc'>) failed` since it only says WARNING ? Again, cloud-init could have provided slightly more useful logging and this would be less of a guessing exercise.

To be honest, the time already spent reading cloud-init logs reminded me why I've gone to lengths to avoid this in the past, especially on NixOS where it's only real utility is better served with a few lines of bash.

In case it's useful --  I did write up a nixos/maintainers script that will auto-build and upload the image to Digital Ocean. I got the iteration cycle down to a few minutes. I also opened another PR that reduces the size of the image by about ~230MB by changing the `cloud-init->cloud-utils` packages. You can find it in here:  https://github.com/colemickens/nixpkgs/blob/digitalocean/nixos/maintainers/scripts/digitalocean/upload-image.sh
