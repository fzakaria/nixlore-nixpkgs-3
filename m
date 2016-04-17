From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2 - replace tmp.mount with tmpfs handling on bootup/activation
Date: Sun, 17 Apr 2016 17:44:20 +0000
Message-ID: <14778.c211067614@nixpkgs.nixlore.dev>
In-Reply-To: <14778@nixpkgs.nixlore.dev>
References: <14778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14778#issuecomment-211067614
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman We do not want /tmp to be subject to changes to configuration unless it is during stage-2. There is an open issue for this, #10670, but it doesn't explain why. Changing how /tmp is mounted without a reboot will hose programs which have written to /tmp. 

You can do it yourself, via tmpOnTmpfs = false and a custom fileSystem entry, but doing it by default would violate the principal of least surprise. Especially since current documentation on /tmp suggests changes to how /tmp is mounted only happens at boot.
