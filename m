From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Sat, 12 May 2018 08:35:34 +0000
Message-ID: <40395.c388539975@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-388539975
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qitkis` dependencies:
```
requirements = [
    "IBMQuantumExperience>=1.9.0",
    "matplotlib>=2.1,<2.2",
    "networkx>=2.0,<2.1",
    "numpy>=1.13,<1.15",
    "ply==3.10",
    "scipy>=0.19,<1.1",
    "sympy>=1.0",
    "pillow>=4.2.1"
]
```
I've just updated `ply` to 3.11. Judging from their [changelog](https://github.com/dabeaz/ply/blob/master/CHANGES) using 3.11 should be fine. So, this line in `setup.py` can be patched to remove the pinning of ply.
