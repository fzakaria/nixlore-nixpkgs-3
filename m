From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Tue, 30 Oct 2018 20:07:33 +0000
Message-ID: <46020.c434450421@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-434450421
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, that looks promising and should hopefully get us out of the immediate problem. Would it be worth it to spin up the gnome job with #49417 ?

Now for the remaining issue (lingering references to things actually in `buildInputs`). Here's an idea: Only  overwrite the paths starting with `/nix/store` that we copy to `new_rpath`. Eg. something like this:
```diff python
modified   mesonbuild/scripts/depfixer.py
@@ -303,6 +303,16 @@ class Elf(DataSizes):
             return
         self.bf.seek(rp_off)
         old_rpath = self.read_str()
+
+        if new_rpath:
+            new_rpath += b':'
+        else:
+            new_rpath = b''
+
+        paths = old_rpath.split(b':')
+        new_rpath += b':'.join(filter(lambda path: path.startswith(b'@storeDir@'), paths))
+        clean_old_rpath = b':'.join(map(lambda path: b'X'*len(path) if path.startswith(b'@storeDir@') else path, paths))
+
         if len(old_rpath) < len(new_rpath):
             sys.exit("New rpath must not be longer than the old one.")
         # The linker does read-only string deduplication. If there is a
@@ -316,6 +326,9 @@ class Elf(DataSizes):
         if not new_rpath:
             self.remove_rpath_entry(entrynum)
         else:
+            self.bf.seek(rp_off)
+            self.bf.write(clean_old_rpath)
+
             self.bf.seek(rp_off)
             self.bf.write(new_rpath)
             self.bf.write(b'\0')
```
Not entirely sure if that would be 100% safe, though if not I'm a bit perplexed about what a general solution would look like. To be on the safe side I guess we could check that the path also ends with `/lib` or something.
