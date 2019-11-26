From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.1.2 -> 7.4.0-exp1 (python 3)
Date: Tue, 26 Nov 2019 01:42:44 +0000
Message-ID: <74195.c558420170@nixpkgs.nixlore.dev>
In-Reply-To: <74195@nixpkgs.nixlore.dev>
References: <74195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74195#issuecomment-558420170
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few remarks:

* Ditched a few dependencies that aren't used (upstream doc is also very conflicting about that, with various out-dated files here and there and various sources)
* There is a BTC functionality, which depends on some unclear version of `bitcoinlib` (uses `import bitcoinlib`) that does not seem to be the one from pypi. So this feature doesn't work.
* The video playback feature doesn't work for me
* The trust network view throws an error;
```
  File "/nix/store/mn14ajx3sv6vfi8dihdfkpl8jm23m42i-tribler-7.4.0-exp1/Tribler/Core/Modules/restapi/trustview_endpoint.py", line 57, in get_node
    return self.node[self.peers.index(peer_key)]
AttributeError: 'TrustGraph' object has no attribute 'node'
```

But overall it manages to do some search, discovery and torrent downloading. I'd say it's in medium shape.

 Keeping commits separate for legibility. Will squash once maintainer and reviewers are happy.
