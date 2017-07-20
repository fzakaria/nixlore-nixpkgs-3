From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 1.3.3 -> 2016.12
Date: Thu, 20 Jul 2017 22:07:37 +0000
Message-ID: <26680.c316843842@nixpkgs.nixlore.dev>
In-Reply-To: <26680@nixpkgs.nixlore.dev>
References: <26680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26680#issuecomment-316843842
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, you're right, I get something similar (but not the same):

```
+++ patchelf --print-rpath /nix/store/rhp66hl8ws6zis2ph6qyfpigfvzsbbhs-meshlab-2016.12/opt/meshlab/plugins/libfilter_ssynth.so
+++ grep -q -F /tmp/nix-build-meshlab-2016.12.drv-0
+++ echo 'RPATH of binary /nix/store/rhp66hl8ws6zis2ph6qyfpigfvzsbbhs-meshlab-2016.12/opt/meshlab/plugins/libfilter_ssynth.so contains a forbidden reference to /tmp/nix-build-meshlab-2016.12.drv-0'
RPATH of binary /nix/store/rhp66hl8ws6zis2ph6qyfpigfvzsbbhs-meshlab-2016.12/opt/meshlab/plugins/libfilter_ssynth.so contains a forbidden reference to /tmp/nix-build-meshlab-2016.12.drv-0
```

It must depend on the nixpkgs base. On the commit in my PR, `d9ac066f24c89fd5e6a577e50063dba699cb6a11`, I get that. But I didn't (and still don't) get this error on my own branch from which I extracted this commit.

I'll try to reproduce the build success on top of an appropriate nixpkgs commit.
