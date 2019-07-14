From: "a-schaefers" <a-schaefers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Sun, 14 Jul 2019 05:46:47 +0000
Message-ID: <31540.c511175351@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-511175351
X-GitHub-Login: a-schaefers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran in to this on a freshly installed unstable system today, as mentioned already, this fixed it:

rm -rf {/var/lib/systemd/timesync,/var/lib/private/systemd/timesync}

systemctl restart systemd-timesyncd.service
