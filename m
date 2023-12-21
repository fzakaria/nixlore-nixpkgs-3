From: "bamhm182" <bamhm182@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Thu, 21 Dec 2023 23:48:49 +0000
Message-ID: <3702.c1867059673@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-1867059673
X-GitHub-Login: bamhm182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, maybe I missed something but if I do not persist the folder `/var/lib/systemd/linger`, lingering does not persist either on my setup. As far as I understand your replies, this behavior is unexpected because activation scripts are run during boot.
> 
> If you want, I can do more tests or create a separate issue.

I noticed this as well. I created a tmpfiles rule to automatically create my `/var/lib/systems/linger/$user` file, but it seems like that rule should already be in there. Is there any reason we would expect linger to be set to true and that file should not exist?
