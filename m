From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_linux-hardkernel:_4.14.47-139_->_4.14.55-146._A?= =?utf-8?q?dditionally,_use_vendo=E2=80=A6?=
Date: Thu, 19 Jul 2018 17:26:31 +0000
Message-ID: <43637.c406353796@nixpkgs.nixlore.dev>
In-Reply-To: <43637@nixpkgs.nixlore.dev>
References: <43637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43637#issuecomment-406353796
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, adding `MALI_GATOR_SUPPORT n` to the `extraConfig` didn't do it. The failure is:
```
../drivers/gator/gator_events_mali_midgard.c:25:10: fatal error: linux/mali_linux_trace.h: No such file or directory
 #include "linux/mali_linux_trace.h"
          ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
which seems like a problem with gator, not with gator support in mali.

Is there a `GATOR_MALI_SUPPORT` option instead?
