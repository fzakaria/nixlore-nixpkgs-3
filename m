From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xcode installation instructions don't work
Date: Thu, 20 Feb 2020 09:02:17 +0000
Message-ID: <80616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80616
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When building on darwin and encountering a Xcode dependency, nixpkgs will suggest to install Xcode 8.2. Following the instructions does not seem to yield the expected hash though.

**To Reproduce**
Steps to reproduce the behavior:
1. Build something on darwin that requires Xcode
2. follow the provided instructions
```
***
Unfortunately, we cannot download Xcode.app automatically.
Please go to https://developer.apple.com/services-account/download?path=/Developer_Tools/Xcode_8.2/Xcode_8.2.xip
to download it yourself, and add it to the Nix store by running the following commands.
Note: download (~ 5GB), extraction and storing of Xcode will take a while

open -W Xcode_8.2.xip
rm -rf Xcode_8.2.xip

nix-store --add-fixed --recursive sha256 Xcode.app
rm -rf Xcode.app

***
```
3. build again
4. be promted with the same instructions.

**Expected behavior**
to have the build continue.

Additional info:
```
$ open -W Xcode_8.2.xip 
$ nix-store --add-fixed --recursive sha256 Xcode.app                                                      
warning: dumping very large path (> 256 MiB); this may run out of memory
/nix/store/pdsw56avjwjqdj0q9dz6lfvzikc69j18-Xcode.app
$ nix-hash --type sha256 --type sha256 --base32 Xcode.app         
1lp3c2fna09f7qmp0y6pcc8vfh8p0mk1pwii1l043qxb92wpi7zc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80616
