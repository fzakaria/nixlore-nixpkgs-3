From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The dbus pkg-config file points to a missing directory
Date: Sun, 01 Feb 2015 10:11:16 +0000
Message-ID: <6086.c72358950@nixpkgs.nixlore.dev>
In-Reply-To: <6086@nixpkgs.nixlore.dev>
References: <6086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6086#issuecomment-72358950
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the problem: without `--pure` it's picking up some other dbus-tools  (from the env probably), and that one is also providing dbus-1.pc, which is the real problem. I'll look deeper and probably remove that file for dbus-tools.
