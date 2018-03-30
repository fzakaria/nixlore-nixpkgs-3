From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `host` fails on 18.03
Date: Fri, 30 Mar 2018 17:02:57 +0000
Message-ID: <38072.c377571142@nixpkgs.nixlore.dev>
In-Reply-To: <38072@nixpkgs.nixlore.dev>
References: <38072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38072#issuecomment-377571142
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what to make of this, but I'm.... having trouble convincing `host` to barf on `/etc/resolv.conf` -- even when I replace mind with yours and bounce `nscd`.  Worst that happens is it hangs  (when I remove the other, valid, nameserver entries).

Oh! "Hooray!" haha, I can trigger it if I use nameserver entries like yours (with "%interface" suffix) **and** remove "search lan".

Furthermore I'll add that using `host` from 17.09 and 17.03 does not have the same error.

EDIT: Apparently latest bind "fixes" :wink: the bit that led me to remove `search lan`, where as it currently/previously ignored resolv.conf errors if it was present: https://gitlab.isc.org/isc-projects/bind9/commit/1f400b68a8e6b7a1111151b512eaee2c49bae2ad
