From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cypari2: 1.3.1 -> 2.0.1
Date: Tue, 30 Oct 2018 11:59:54 +0000
Message-ID: <49446.c434273241@nixpkgs.nixlore.dev>
In-Reply-To: <49446@nixpkgs.nixlore.dev>
References: <49446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49446#issuecomment-434273241
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pytest` update in bea4b361a0e3a21b1e9a69d56f1ebd16fb38a296 broke the `checkPhase` of `python2.pkgs.entrypoints` (not `python3`). Apparently there was some warning added and the tests count warnings:
```
=================================== FAILURES ===================================
___________________________________ test_bad ___________________________________

    def test_bad():
        bad_path = [osp.join(samples_dir, 'packages3')]
    
        with warnings.catch_warnings(record=True) as w:
            group = entrypoints.get_group_named('entrypoints.test1', bad_path)
    
        assert 'bad' not in group
>       assert len(w) == 1
E       assert 2 == 1
E        +  where 2 = len([<warnings.WarningMessage object at 0x7ffff17852d0>, <warnings.WarningMessage object at 0x7ffff1766f10>])
```
Should be harmless.
