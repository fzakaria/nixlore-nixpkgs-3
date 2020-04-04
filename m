From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sat, 04 Apr 2020 17:38:55 +0000
Message-ID: <76420.c609063743@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-609063743
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm apparently it is not set to the path of bash of the FHS env for me, but to the global bash. That's why when i change the path to be the path in FHS env. When I follow the path for `/usr/bin/bash`, this is what I get:
```
bash-4.4$ which bash
/usr/bin/bash
bash-4.4$ ls -l /usr/bin/bash
lrwxrwxrwx 1 nobody nogroup 101 Jan  1  1970 /usr/bin/bash -> /nix/store/na57g8901p979dy8639khb0qrc1zj3aj-android-studio-stable-3.6.1.0-fhs-env-usr-target/bin/bash
bash-4.4$ ls -l /nix/store/na57g8901p979dy8639khb0qrc1zj3aj-android-studio-stable-3.6.1.0-fhs-env-usr-target/bin/bash
lrwxrwxrwx 1 nobody nogroup 77 Jan  1  1970 /nix/store/na57g8901p979dy8639khb0qrc1zj3aj-android-studio-stable-3.6.1.0-fhs-env-usr-target/bin/bash -> /nix/store/kp60cyq5iig35gzp7l2pr0ilxxa4m919-bash-interactive-4.4-p23/bin/bash
```

So in the end it points to `kp60cyq5iig35gzp7l2pr0ilxxa4m919-bash-interactive-4.4-p23` instead of the default `rn5dmlak31vg3fjv94y8gwy1pn6vbdab-bash-interactive-4.4-p23`.
As soon as I use the default value, the terminal breaks, but when I use `/usr/bin/bash`, everything works fine (except that I cannot call programs outside the FHS, but this might be expected?).
