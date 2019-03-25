From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack crashes on upload
Date: Mon, 25 Mar 2019 15:31:43 +0000
Message-ID: <58273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58273
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Slack crashes when trying to open the window that one can use to upload a file. 

> /run/current-system/sw/bin/slack
> (electron) 'app.makeSingleInstance(cb)' is deprecated. Use 'app.requestSingleInstanceLock() and app.on('second-instance', cb)' instead.
> Creating Slack Application
> Cannot upload crash dump: cannot exec /usr/bin/wget
> Failed to get crash dump id.
> Report Id: 
> Segmentation fault
> 

### Steps to reproduce
Press the '+'-button and select 'Your computer' in a chat.

## Technical details
This happens with the `master` version of Slack that was updated a few days ago.

> slack[14978]: segfault at 0 ip 00007f553a42a9fd sp 00007ffd5424ea18 error 6 in libc-2.27.so[7f553a2fa000+13d000]

cc: @dtzWill (author), @srhb (person who merged)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58273
