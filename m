From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Wed, 31 Oct 2018 03:20:37 +0000
Message-ID: <46020.c434547545@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-434547545
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From when I was looking at the `extraUtils` issue when I was trying to build it on the gnome3 update branch:

```
output '/nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils' is not allowed to refer to the following paths:                                                                                                    
       /nix/store/drm0a6hdflrmd3c71ams843z6hd9hs5n-xz-5.2.4
$ grep -Ri /nix/store/drm0a6hdflrmd3c71ams843z6hd9hs5n-xz-5.2.4 /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/
# no matches, what gives?
$ grep -Ri drm0a6hdflrmd3c71ams843z6hd9hs5n-xz-5.2.4 /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/
Binary file /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/bin/scsi_id matches
Binary file /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/bin/cdrom_id matches
Binary file /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/bin/v4l_id matches
Binary file /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/bin/ata_id matches
Binary file /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/sbin/scsi_id matches
Binary file /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/sbin/cdrom_id matches
Binary file /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/sbin/v4l_id matches
Binary file /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/sbin/ata_id matches
$ readelf --string-dump .dynstr /nix/store/kdvj619qkggcs7wsxk1rxc5xwpaiarpg-extra-utils/sbin/scsi_id | grep drm0a6hdflrmd3c71ams843z6hd9hs5n-xz-5.2.4
  [   4a8]  e/drm0a6hdflrmd3c71ams843z6hd9hs5n-xz-5.2.4/lib:$ORIGIN/../../../../../nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-lz4-1.8.3/lib:$ORIGIN/../../../../../nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-2.32.1/lib:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-systemd-239-lib/lib64:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-systemd-239-lib/lib:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.27/lib:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-7.3.0-lib/lib
```

So apparently a binary containing a reference to  `e/drm0a6hdflrmd3c71ams843z6hd9hs5n-xz-5.2.4/lib` is considered as referring to, presumably `/nix/store/drm0a6hdflrmd3c71ams843z6hd9hs5n-xz-5.2.4`? Why? `e/drm0a6hdflrmd3c71ams843z6hd9hs5n-xz-5.2.4/lib` is clearly not a valid store path...

It seems `nuke-refs` - which is used in `extraUtils` - scans for `store-dir/hash-regex` and replaces it with `store-dir/dummy-hash` which seems reasonable (scanning for just `hash-regex` in binaries and replacing that.. could be problematic? haha). So it can't catch the truncated hash as shown above.

On the Nix side - which as far as I can tell is what scans for the references - the scanner only looks for the hash part of the paths of the derivation's inputs. I don't really grok C++ but as far as I can tell it does something like this?:

```
for input in inputs:
   hash = store_path_hash_of_input(input)
   if grep_output hash then
     echo "found reference"
     die
```

dtzWill might perhaps know better how the reference scanning works in Nix?

Leaving that aside... I'm not too familiar with how this works but could the depfixer.py a) first grab the old rpath b) do what `nuke-refs` does` c) rewrite the rpath with the one from b) and finally d) write the new one?
