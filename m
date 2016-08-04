From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install runtime executables for k3b.
Date: Thu, 04 Aug 2016 02:44:59 +0000
Message-ID: <3729.c237437503@nixpkgs.nixlore.dev>
In-Reply-To: <3729@nixpkgs.nixlore.dev>
References: <3729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3729#issuecomment-237437503
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find any documentation about this anywhere else, so I'm putting in here in case it helps others.  If you get errors from k3b that cdrecord doesn't have the right permissions, the fix is to add `cdrtools` to your `environment.systemPackages`, then set `security.setuidPrograms = [ "cdrecord" ]`.  Finally, in the k3b settings dialog, under programs, select the `/var/setuid-wrappers/cdrecord` option under "cdrecord" and click "Set Default".

Is there any way to make the `k3b` package spit this info out on stdout when it's installed?
