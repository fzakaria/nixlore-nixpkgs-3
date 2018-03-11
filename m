From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pythonPackages.macfsevents: init at 0.8.1
Date: Sun, 11 Mar 2018 21:13:26 +0000
Message-ID: <36825.c372149732@nixpkgs.nixlore.dev>
In-Reply-To: <36825@nixpkgs.nixlore.dev>
References: <36825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36825#issuecomment-372149732
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, python packages that depend on frameworks still suffer from https://github.com/NixOS/nixpkgs/issues/12346, https://github.com/NixOS/nixpkgs/issues/31865. Sadly interpreters need DYLD_FRAMEWORK_PATH as a workaround, both for tests like this case and in the final wrapper of the command that depends on it.
```
DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
```
