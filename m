From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: fix enableSystemd=false build
Date: Thu, 07 May 2020 22:59:57 +0000
Message-ID: <87200.c625538984@nixpkgs.nixlore.dev>
In-Reply-To: <87200@nixpkgs.nixlore.dev>
References: <87200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87200#issuecomment-625538984
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please split in two commits: one that does the fix and another that does cleanup. Also, why is this PR removing the withStatic flag?

Removing the `withStatic` flag was a mistake. I thought it had a different use than additionally enabling static libraries.

After testing again with the `withStatic` flag I found that when building with `withStatic=true` and `enableSystemd=true` the `libusb-1.0.la` fixup actually alters the file, which no other configuration does.

There seem to be no packages that depend on this fixup. The only package which sets `withStatic=true` is `stlink`, but only for MacOS. Should I also remove this unused workaround?
