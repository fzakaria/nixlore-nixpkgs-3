From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Tue, 21 Mar 2017 18:15:13 +0000
Message-ID: <24133.c288170900@nixpkgs.nixlore.dev>
In-Reply-To: <24133@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#issuecomment-288170900
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's more to it:

```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: minimal, offscreen, xcb, vnc.

Reinstalling the application may fix this problem.
[1]    29183 abort      result/bin/antimicro
```

That's some random Qt 5 application on master. It was unwrapped but when I wrapped it nothing has changed. Any idea what's going on (this is without the patch)?
