From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make local udev rules higher prioritized
Date: Wed, 17 Feb 2016 10:54:55 +0000
Message-ID: <13059.c185152626@nixpkgs.nixlore.dev>
In-Reply-To: <13059@nixpkgs.nixlore.dev>
References: <13059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13059#issuecomment-185152626
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and it also doesn't look to me this would fix your problem. FWIW, I have thought that relative paths won't work in udev altogether (same as in systemd), and `PATH` is set not for `PROGRAM` calls, but for _sh calls in PROGRAM_, like:

```
PROGRAM="/bin/sh -c 'fc-get-disk-alias %k'"
```
