From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder exec python processes which don't inherit the python path
Date: Sat, 12 Oct 2019 05:02:40 +0000
Message-ID: <70986.c541285476@nixpkgs.nixlore.dev>
In-Reply-To: <70986@nixpkgs.nixlore.dev>
References: <70986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70986#issuecomment-541285476
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here is an example](https://github.com/twhitehead/nixpkgs/commit/21c3fcd9e38819588531fc459563fd3aaa78267d) of what I was thinking of. I can't actually test this against the `19.09` or `master` branches as the `spyder` no longer compiles due to `pyqt` having been moved  to 5.13.
```
  Collecting pyqt5<=5.12; python_version >= "3" (from spyder==3.3.3)
    ERROR: Could not find a version that satisfies the requirement pyqt5<=5.12; python_version >= "3" (from spyder==3.3.3) (from versions: none)
  ERROR: No matching distribution found for pyqt5<=5.12; python_version >= "3" (from spyder==3.3.3)
```
I tested something similar against the 19.03 branch, and it worked okay though.
