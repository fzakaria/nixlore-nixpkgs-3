From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: profile-sync-daemon: New version available and useOverlayFS?
Date: Sun, 29 Jul 2018 23:11:47 +0000
Message-ID: <6576.c408712883@nixpkgs.nixlore.dev>
In-Reply-To: <6576@nixpkgs.nixlore.dev>
References: <6576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6576#issuecomment-408712883
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @prikhi.  The current profile-sync-daemon-v5.53 NixOS package does not work on NixOS version 18.03 with the default bash version (4.4.12 on kernel 4.14.56).  A post installation review of the psd service status or `psd preview` command shows the following type of error:

`/run/current-system/sw/bin/psd: line 395: ${#DIRArr[@]##*/}: bad substitution`

This error has been noted in the upstream as occurring starting with Bash 4.4.  It has been fixed in a newer psd version.  Relevant links are:

[https://github.com/graysky2/profile-sync-daemon/issues/182](url)

and

[https://github.com/graysky2/profile-sync-daemon/pull/185](url)

It looks like psd v6.26 is the first version to contain the fix with the most recent tagged version of psd being at v6.33.

John
