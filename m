From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 31 freezes when trying to open gmail.com
Date: Sun, 17 Aug 2014 21:50:29 +0000
Message-ID: <3652.c52436556@nixpkgs.nixlore.dev>
In-Reply-To: <3652@nixpkgs.nixlore.dev>
References: <3652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3652#issuecomment-52436556
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some investigations: The very same error messages are produced by gst-discoverer-0.10 binary from my system's PATH (it freezes too at some point). The  gst-discoverer-0.10 binary is used by ...

[grwlf@greyblade ~/proj/nixdev/nixpkgs ]$ readlink `which gst-discoverer-0.10`
/nix/store/a5bq38iyx5rlg5a03bpd300j3rlxfyhj-gst-plugins-base-0.10.36/bin/gst-discoverer-0.10

[grwlf@greyblade ~/proj/nixdev/nixpkgs ]$ nix-store -q --referrers /nix/store/a5bq38iyx5rlg5a03bpd300j3rlxfyhj-gst-plugins-base-0.10.36
/nix/store/a5bq38iyx5rlg5a03bpd300j3rlxfyhj-gst-plugins-base-0.10.36
/nix/store/yfz92ga4p9mlvwlhpck70m1xzgp501wr-xfce4-mixer-4.10.0
/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path
/nix/store/d2b2r9vw5qyyd2z5fylywiivfcvi1xhx-system-path
/nix/store/d2yisms1vyvq2ycfzn5fdibpsg0g4lah-system-path
/nix/store/j1h3fnbcxy550z8z1y2m7by4wclis0ga-system-path
/nix/store/rsxfnpilr3vpz4n9ab1nxijw8558vipj-system-path

... xfce4-mixer. It turns out, that there are legacy/ gstreamer which is used by most of packages from all-packages.nix, and "non-legacy" gstreamer. What may break there?
