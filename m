From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-packages scikit-learn: doctests fail at 15.09 and master
Date: Thu, 27 Aug 2015 09:34:00 +0000
Message-ID: <9472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9472
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several doctests fail. 
http://hydra.nixos.org/build/25138079/log/raw
All values are actually correct in the failed tests, its just that the doctests haven't explicitly specified the dtype:

```
Expected:
    array([[1, 0, 0, 0],
           [0, 0, 0, 1]])
Got:
    array([[1, 0, 0, 0],
           [0, 0, 0, 1]], dtype=int32)
```

I'll send a PR upstream to add the dtypes. How to handle this for now? Is it possible to only disable doctests?

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9472
