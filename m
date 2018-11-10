From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sat, 10 Nov 2018 10:49:52 +0000
Message-ID: <46020.c437575221@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-437575221
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minimal fix for the `nuke-refs` issue could be to simply preemptively nuke any nix store reference that would be cut in half by meson's RPATH rewrite. I would think it's safe to assume that cutting a RPATH entry in half will make it unusable for any purpose, so nuking it fully shouldn't break anything that's not already broken, making it possible to get this out of the door?

So something like this in `fix_rpathtype_entry`:
```python
        cut = len(new_rpath)
        if cut < len(old_rpath) and old_rpath[cut] != b':':
            start = old_rpath.rfind(b':', 0, cut) + 1
            to = old_rpath.find(b':', start)
            to = len(old_rpath) if to == -1 else to
            cut_ref = old_rpath[start:to]
            if cut_ref.startswith(b'@storeDir@'):
                old_rpath = old_rpath[0:start] + b'X'*len(cut_ref) + old_rpath[to:]
```
Building systemd using this meson patch seems to fix the current issue at least (test branch with some print debugging: https://github.com/hedning/nixpkgs/commits/meson-rpath)
