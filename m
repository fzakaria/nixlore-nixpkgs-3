From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-tmpfiles-setup failes on reiserfs (and probably other filesystems)
Date: Fri, 05 Aug 2016 17:21:49 +0000
Message-ID: <17544.c237909926@nixpkgs.nixlore.dev>
In-Reply-To: <17544@nixpkgs.nixlore.dev>
References: <17544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17544#issuecomment-237909926
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For convenience, this is the [suggested work-around](https://github.com/systemd/systemd/issues/560#issuecomment-126340181):

> If you want to disable it, simply symlink /dev/null to /etc/tmpfiles.d/journal-nocow.conf. This will mask the file, as tmpfiles.d follows the usual rule that files in /etc override similar named files in /usr/lib and can be masked away by symlinking /dev/null over it. See tmpfiles.d(5) for more info.
