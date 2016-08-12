From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add kde5.kdenlive again
Date: Fri, 12 Aug 2016 12:57:10 +0000
Message-ID: <13820.c239438921@nixpkgs.nixlore.dev>
In-Reply-To: <13820@nixpkgs.nixlore.dev>
References: <13820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13820#issuecomment-239438921
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get it starting fine, but I'm stopped again at "Add clip", that triggers:

couldn't create slave: "Unable to create io-slave:\nklauncher said: Protocol desconegut ?file?.\n"

---

I fought with the libkdeinit5_klauncher.so failure of kinit too, and finally I found that
it's the kinit-libpath.patch !! It picks NIX_PROFILES env var to find libs. I was really confused by that behaviour, specially because I read kinit src without considering the patch first.

No idea about the unknown protocol "file" yet, but seems unrelated to libkdeinit5_klauncher.so affair.
