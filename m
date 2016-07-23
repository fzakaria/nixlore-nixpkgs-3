From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pitivi runtime error on master
Date: Sat, 23 Jul 2016 20:34:42 +0000
Message-ID: <15812.c234738724@nixpkgs.nixlore.dev>
In-Reply-To: <15812@nixpkgs.nixlore.dev>
References: <15812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15812#issuecomment-234738724
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor the issue is caused by meson being too old and not having `modules.pkgconfig`. I've updated meson at https://github.com/NixOS/nixpkgs/pull/17217.

After that update, your pitivi builds, but fails to run with:

```
ERROR - The following hard dependencies are unmet:
==================================================
- Gst version 1.8.1.0 is installed but Pitivi requires at least version 1.8.2
- GES version 1.8.1.0 is installed but Pitivi requires at least version 1.8.2
- gstgtk version 1.8.1 is installed but Pitivi requires at least version 1.8.2
Missing soft dependency:
- pycanberra not found on the system
    -> enables sound notifications when rendering is complete
```
