From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: 67.0.4 -> 68.0 [Critical security fixes]
Date: Wed, 10 Jul 2019 16:20:15 +0000
Message-ID: <64577.c510131246@nixpkgs.nixlore.dev>
In-Reply-To: <64577@nixpkgs.nixlore.dev>
References: <64577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64577#issuecomment-510131246
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking at this! :+1:

> I could not build the source package. It results in `OSError: [Errno 17] File exists: '/build/firefox-68.0/obj-x86_64-pc-linux-gnu/_virtualenvs/init/lib/python2.7/lib-dynload'`.
> As the update contains critical security fixes, I made this PR only for `firefox-bin` rather than tackling the error. I will investigate it in the weekend if anyone don't.

Before I went on vacation I tried building the latest beta release. Removing the `obj-x86_64-linux-gnu` directory seemed to be fine. That seems to be an build artifact from the firefox release process that shouldn't be there(?).

Afterwards I was running into an issue with `rust-cbindgen` (https://github.com/eqrion/cbindgen/issues/338) on newer version. I did not investigate further where that comes from. With my currently very spotty internet connection I can not continue on it as well. Manually verifying and disabling tests for now could work.
