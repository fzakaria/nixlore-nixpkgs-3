From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bidirectional container access
Date: Mon, 11 Jul 2016 11:53:43 +0000
Message-ID: <16754.c231713384@nixpkgs.nixlore.dev>
In-Reply-To: <16754@nixpkgs.nixlore.dev>
References: <16754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16754#issuecomment-231713384
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes Confirmed

As far as I understand `mymachines` - it is for host to detect containers without entries in `/etc/hosts`. It does nothing for containers themself.

(BTW According to docs, the config is slightly misplaced

> It is recommended to place "mymachines" after the "files" or "compat" entry of the 
> /etc/nsswitch.conf lines to make sure that its mappings are preferred over other 
> resolvers such as DNS, but so that /etc/hosts, /etc/passwd and /etc/group based mappings 
> take precedence.
> https://www.freedesktop.org/software/systemd/man/nss-mymachines.html

a bit related to https://github.com/NixOS/nixpkgs/pull/6004 )
