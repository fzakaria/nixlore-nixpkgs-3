From: "tera-torn" <tera-torn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwd root - installs password hash into world-readable /etc/passwd
Date: Fri, 19 Feb 2016 06:52:04 +0000
Message-ID: <13079.c186089166@nixpkgs.nixlore.dev>
In-Reply-To: <13079@nixpkgs.nixlore.dev>
References: <13079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13079#issuecomment-186089166
X-GitHub-Login: tera-torn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unix is stupid what else can I say, if a user with decades of administrative experience is making this kind of mistake and leaving world-readable hashes around. It's just too easy to screw up - security features should not be this easy to screw up, and linux and every other unix should fix it, because there isn't any real reason not to. nobody in their right mind on a modern unix EVER expects a hash to be stored in /etc/password, mis-edited fields be damned.

Also, this only occurred, as noted, because chroot from the livecd failed to chroot me to /mnt so that I _could_ run the appropriate administrative commands and not edit files manually. But that is fodder for another bug.
