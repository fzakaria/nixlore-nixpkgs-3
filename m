From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Resume from hibernate fails in LVM on LUKS setup
Date: Fri, 24 Jun 2016 20:03:32 +0000
Message-ID: <8803.c228448717@nixpkgs.nixlore.dev>
In-Reply-To: <8803@nixpkgs.nixlore.dev>
References: <8803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8803#issuecomment-228448717
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@j1r1k I believe I had tried this at the time, and found that it didn't fix my problem or was it necessary. I found that my issue was hat my laptop (hp stream) has an emmc hard drive, and similar to the LVM setup described above, stage-1-init.sh was not waiting for the driver to come up. 

I could find no other fix than adding a delay, and this is still in my config. I am not sure if the issue has been resolved.
