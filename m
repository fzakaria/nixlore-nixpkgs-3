From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating the < xonsh > shell
Date: Wed, 24 Oct 2018 03:29:16 +0000
Message-ID: <48531.c432499753@nixpkgs.nixlore.dev>
In-Reply-To: <48531@nixpkgs.nixlore.dev>
References: <48531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48531#issuecomment-432499753
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abhi18av r-ryantm is a bot, if you want to talk to a person, please @ryantm

Here is the log that r-ryantm produced while trying to build xonsh (these logs are available at https://github.com/ryantm/nixpkgs-update/issues/62):

```
2018-10-03T04:54:49 xonsh 0.6.8 -> 0.7.10
2018-10-03T04:55:44 nix build failed.
tests/test_ptk_history.py s                                              [ 84%]
tests/test_ptk_multiline.py sssssss                                      [ 84%]
tests/test_python_completers.py ...........                              [ 85%]
tests/test_replay.py ...                                                 [ 85%]
tests/test_tools.py .................................................... [ 87%]
........................................................................ [ 89%]
........................................................................ [ 91%]
........................................................................ [ 94%]
........................................................................ [ 96%]
........................................................................ [ 98%]
...                                                                      [ 98%]
tests/test_vox.py .....                                                  [ 99%]
tests/test_wizard.py ....                                                [ 99%]
tests/test_xontribs.py ....                                              [ 99%]
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [ 99%]
tests/test_lib/test_collections.py ............                          [100%]

=================================== FAILURES ===================================
____________________________ xonsh test: test_indir ____________________________
xonsh execution failed
  File "/build/source/tests/test_lib/test_os.xsh", line 10, in test_indir
    assert ![pwd].output.strip() == tmpdir
AssertionError: 
----------------------------- Captured stdout call -----------------------------
/build/source
~/tmp6_3jsgky ~/source
/build/tmp6_3jsgky
~/source
======= 1 failed, 3039 passed, 26 skipped, 4 deselected in 30.06 seconds =======

2018-10-03T04:55:44 FAIL
```

Unfortunately, r-ryantm can only do basic updates of bumping version numbers and hashes, and when it bumps the version and hash of xonsh, it doesn't build. If someone fixes the build, r-ryantm will probably be able to do trivial updates that don't need new dependencies, compiler flags, etc.
