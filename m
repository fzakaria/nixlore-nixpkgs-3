From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcache udev rules not installed outside initrd
Date: Thu, 01 Jun 2017 20:27:24 +0000
Message-ID: <26281.c305610619@nixpkgs.nixlore.dev>
In-Reply-To: <26281@nixpkgs.nixlore.dev>
References: <26281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26281#issuecomment-305610619
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of making the rules file from bcache-tools depend on ${bash}/bin/sh instead of /bin/sh, and then making sure that ${bash}/bin/sh is replaced with something appropriate when the file is copied for the initrd (like the other replacements are handled). Then we can simply extend the bcache nixos module with "services.udev.packages = [ bcache-tools]" and everything should work, I think.

CC @abbradar, author of the patch that introduces /bin/sh in the udev rules. Does that sound like a plan?
