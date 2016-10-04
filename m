From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Verify that X server logs are written to the journal
Date: Tue, 04 Oct 2016 21:48:16 +0000
Message-ID: <19236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19236
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xorg logging behavior was changed in  d84741a4bfb6ed2531ec7154479c147d2c9a737c, though, for example there was no support in `sddm` for this working correctly and logs were silently discarded.
So, it would be better to check whether all  display managers are working as expected with those changes.

If someone wants to help -- please check if `journalctl -u display-manager.service` contains X logs and write a comment with your display manager here.
- [x] `kdm` fixed in d84741a4bfb6ed2531ec7154479c147d2c9a737c
- [x] `sddm` fixed in #19235
- [ ] `gdm`
- [x] `slim`
- [ ] `lightdm`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19236
