From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Release quality 17.09
Date: Tue, 31 Oct 2017 17:04:47 +0000
Message-ID: <31045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31045
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At NixCon 2017 it appeared as if the release managers thought their release went well. Via this message I would like to provide some data to the contrary.

I tried to upgrade on two different machines to 17.09 and none of them worked without reconfiguration or without removing features. As such I am still stuck at 17.03 on both and haven't bothered upgrading other machines.

For example:
- Skype doesn't work anymore (broken download)
- Flash failed (has been fixed, but by the time 10 people have discovered it, you already failed)
- NFS with autofs or systemd doesn't work due to a missing symbol (open for months)

It is great that doing a rollback was possible (although it does restart the network connection, which would result in some downtime on production infrastructure), but as far as I am concerned no working 17.09 release with feature parity from 17.03 has been released. 

I am also not happy with the discontinued support of 32 bits code when other distributions still support newer 32 bits code. Not sure whether this is specific to 17.09.

There are just a small number of critical packages that tens of millions of people use of which Skype and Flash are an example. NFS is used by a lot of businesses and as such should also be considered important. I don't understand how one can make a release without systematically creating tests based on e.g. Debian's popcon download measures to see whether a package still works. If a release has any QA done on it, I have missed it. 

What is the point of tagging some git version as a release when the QA on it is non-existent?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31045
