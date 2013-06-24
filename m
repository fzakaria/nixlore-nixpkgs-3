From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Extension Pack do not use requireFile (to prevent PUEL violations) anymore
Date: Mon, 24 Jun 2013 11:32:27 +0000
Message-ID: <672.c19901614@nixpkgs.nixlore.dev>
In-Reply-To: <672@nixpkgs.nixlore.dev>
References: <672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/672#issuecomment-19901614
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, everything is now working fine after a reboot.
I may have been due to a kernel upgrade since my last reboot, sorry for the annoyance :confused:

By speaking about the commit https://github.com/NixOS/nixpkgs/commit/6c86398ff3f56794b0ef08f7613cabe8ef5652fb, and the remark by @vcunat:

```
I saw no reason to use requireFile, it seems normally downloadable.
```

The reason of the requireFile is that the virtualbox extension pack is licensed under a specific license which restricts its use to evaluation and personal use (see https://www.virtualbox.org/wiki/VirtualBox_PUEL for details).

```
In summary, the VirtualBox PUEL allows you to use VirtualBox free of charge:
* for personal use or, alternatively,
* for product evaluation.
In addition, academic use of VirtualBox is also permitted free of charge by the PUEL.
```

The requireFile is here to force the user be be aware of these restrictions (or at least to take him to the page where the license is mentioned) by manually going to the website. By removing it, there is no more prevention of potential violations of the PUEL.

Is there a way to force a user to accept a license in NixOS ? If yes, it may be an alternative and compliant solution.
