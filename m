From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glusterfs: 3.10.2 -> 3.12.0
Date: Wed, 27 Sep 2017 22:39:42 +0000
Message-ID: <29062.c332675932@nixpkgs.nixlore.dev>
In-Reply-To: <29062@nixpkgs.nixlore.dev>
References: <29062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29062#issuecomment-332675932
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Quick summary:** Please merge #29868 first and afterwards merge this.

---

I have rebased this PR on top of #29868.

This PR should wait until #29868 is merged (so that the number of commits is reduced back to 1).

I have tested the 3.10.2 -> 3.12.1 upgrade with my example nixops deployment at https://github.com/nh2/nixops-gluster-example that anybody should be able to reproduce. Specifically, when cherry-picking the commit in this PR on top of the nixpkgs [I link in the README](https://github.com/nh2/nixops-gluster-example/commit/68c1cb700f695a2d82c0cc192bc524522183aa81#diff-04c6e90faac2675aa89e2176d2eec7d8R55), I could perform the upgrade.

The results suggested that a simple `nixops deploy` upgraded the gluster cluster successfully.

The only thing that didn't advance automatically to the new version was the geo-replication session.
This is because gluster unfortunately hardcodes the paths to various binaries into a config file at the time the session is created, namely into `/var/lib/glusterd/geo-replication/NAME/gsyncd.conf`. I upgraded the georep session with

```
nixops ssh-for-each -d gluster-test "perl -p -i -e 's/758q3xl9bfyg20x39nc6zrgnh52q1k75-glusterfs-3.10.2/wprv5aypnrz1nsc1r1ppr4g0bmhc0bgb-glusterfs-3.12.1/g' /var/lib/glusterd/geo-replication/distfs_10.0.1.1_distfs-georep/gsyncd.conf"
```

and this is also how I would recommend other NixOS glusterfs-geo-replication users to upgrade their georep sessions (though I doubt that there are any apart from me currently).
