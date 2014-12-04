From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hibernate resume no longer works
Date: Thu, 04 Dec 2014 11:26:34 +0000
Message-ID: <5219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On recent staging resuming from suspend-to-HDD fails. As that can be a painful thing, I believe it's a release blocker (I reproduced 4/4 now).

It might be related to systemd changing the swap handling, as discussed e.g. in #5202. I'm not sure what parts of which logs are useful, so just ask me; I guess this one is too late:

```
swapon: /dev/sda6: software suspend data detected. Rewriting the swap signature.
```

CC: @edolstra, @wkennington, @iElectric.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5219
