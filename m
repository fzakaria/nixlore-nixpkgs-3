From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fujitsu Touchpad works only while ZFS supported
Date: Tue, 19 Feb 2019 05:25:48 +0000
Message-ID: <55806.c464988385@nixpkgs.nixlore.dev>
In-Reply-To: <55806@nixpkgs.nixlore.dev>
References: <55806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55806#issuecomment-464988385
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I wonder whether adding the ZFS module packages to extra kernel module packages, then loading just icp and spl would help.

Or whether just loading random mainline modules would help — apparently no extra relevant modules are loaded, but maybe there is some timing mechanism…

What `lspci -k` says about the touchpad with/without ZFS?
