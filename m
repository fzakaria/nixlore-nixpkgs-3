From: "criena" <criena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshguard doesn't start ("No such file or directory")
Date: Thu, 12 Apr 2018 09:12:34 +0000
Message-ID: <33313.c380734199@nixpkgs.nixlore.dev>
In-Reply-To: <33313@nixpkgs.nixlore.dev>
References: <33313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33313#issuecomment-380734199
X-GitHub-Login: criena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation I found out that systemd fails to start the service due to the following setting in sshguard.service:

> ReadWriteDirectories=/run/sshguard /var/lib/sshguard

If these directories do not exist, systemd refuses to start the service. The solution would therefore to either create the directories during the installation or to add a prefix to the directories ("-"), which makes systemd ignore the non-existance of the directories.

As a quick workaround I created the two directories manually. Works fine now.
