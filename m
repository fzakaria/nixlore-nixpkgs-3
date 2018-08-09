From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `PYTHONHOME` propagates to subprocesses, breaking Python scripts written against different versions
Date: Thu, 09 Aug 2018 17:06:31 +0000
Message-ID: <44648.c411829061@nixpkgs.nixlore.dev>
In-Reply-To: <44648@nixpkgs.nixlore.dev>
References: <44648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44648#issuecomment-411829061
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, its a known issue and a reason why environment variables should be avoided. Note this problem exists not just with Python, but in many places in Nixpkgs where we use wrappers.

For creating an environment there are essentially two options:
1. set `$PYTHONHOME` so that all modules can be found relative to its value;
2. copy in `pythonX.Y`, and copy in all executable scripts, and patch their shebangs. 

Option 1) was chosen. There have been some experiments with other solutions, such as https://github.com/NixOS/nixpkgs/pull/25985.

Closing because it's a known issue. Adding, say, a warning to the docs wouldn't be a bad idea so a PR is  welcome!
