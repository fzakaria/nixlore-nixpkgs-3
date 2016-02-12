From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] use File::Spec to remove double backslashes from grub conf file
Date: Fri, 12 Feb 2016 16:55:15 +0000
Message-ID: <12956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12956
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request fixes the double backslash issue without turning relative paths into absolute ones. My previous pull request used Cwd::abs_path() which mangled relative paths in the boot.cfg file.

Here is some example usage of File::Spec from the command line to give some intuition about how it works:

```
$ perl -MFile::Spec -le 'print File::Spec->canonpath("//")' 
/
$ perl -MFile::Spec -le 'print File::Spec->canonpath("./test")' 
test
$ perl -MFile::Spec -le 'print File::Spec->canonpath("a/b/c")' 
a/b/c
$ perl -MFile::Spec -le 'print File::Spec->canonpath("//test")'
/test
```

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12956
base-commit: 1f952e0172818b2185125b7775111040777f69e4
