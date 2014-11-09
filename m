From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fileSystems."/".device with space messes up stab
Date: Sun, 09 Nov 2014 19:24:12 +0000
Message-ID: <4914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4914
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put a line like:

```
fileSystems."/".device = "/dev/disk/by-partlabel/Linux filesystem";
```

when I should have put:

```
 fileSystems."/".device = "/dev/disk/by-partlabel/Linux\ filesystem";
```

(Actually, that second one doesn't help either and I haven't figured out what does.)

When `nixos-install` writes `/etc/fstab` it doesn't get quoted (it probably should if that's possible) so you need to escape the space or at least error out. `nixos-rebuild switch` let me make this mistake too. Then it wouldn't let me fix my mistake and couldn't roll it back. Just kept saying it died in `/nix/var/nix/profiles/system/bin/switch-to-configuration` at line 239 which is where it validates the strings in your current `/etc/fstab` instead of validating the new one it's going to create. I had to mount my volume read/write to fix it in `/nix/store`. Is it a good idea? No.

So, to summarize, 3 things:
- Quote strings if possible
- Validate the new string
- Don't validate the old string we're trying to get rid of instead
## Update

You can supposedly escape spaces with `\040`. I tried that as well as `\\040` in case nix thinks I'm escaping the 0 and still no luck so I actually gave up and just renamed the stupid partitions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4914
