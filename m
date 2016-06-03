From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tarsnap often wants fsck
Date: Fri, 03 Jun 2016 09:07:37 +0000
Message-ID: <15948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15948
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jun 02 09:50:18 guava tarsnap@-start[14392]: tarsnap: Sequence number mismatch: Run --fsck
Jun 02 09:50:18 guava tarsnap@-start[14392]: tarsnap: Error creating new archive
Jun 02 09:50:18 guava tarsnap@-start[14392]: tarsnap: Error exit delayed from previous errors.
```

I wonder if we should run `fsck` by default in the service? This is very common and blocks my backup, which has poor visibility unless I'm fiddling with systemd.

@thoughtpolice thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15948
