From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation regression due to CC and CXX being set
Date: Sun, 25 Jan 2015 15:26:10 +0000
Message-ID: <5949.c71377239@nixpkgs.nixlore.dev>
In-Reply-To: <5949@nixpkgs.nixlore.dev>
References: <5949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5949#issuecomment-71377239
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code in staging seems OK to me _for non-cross builds_. For cross builds it is incorrect to set CC/CXX to native-compilers, because configure-scripts usually understand them as cross-compilers. In the cross-compile scenario, I think that it is most common to see BUILD_CC/BUILD_CXX used as native-compilers. So, I would do this:
- In cc/gcc-wrapper setup-hook.sh, make the CC/CXX export conditional under `if [ -z "$crossConfig" ]`, and in the else case, set BUILD_CC/BUILD_CXX instead.
- In cross-gcc-wrapper setup-hook.sh, export CC/CXX to cross-compilers:

```
export CC=${crossConfig}-gcc
export CXX=${crossConfig}-g++
```
