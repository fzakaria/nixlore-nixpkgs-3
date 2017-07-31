From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Mon, 31 Jul 2017 07:19:45 +0000
Message-ID: <27105.c318988830@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-318988830
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth: that would result into the file being writable (by root) but overwritten on each activation, right?  I wonder what's the use case &ndash; is there some SW that wants to write into it?

@NeQuissimus: right, adding a list from a (potentially large) file is something we *do* want to support.  I should've noticed.  Undeprecating `extraHosts` seems the best way ATM.
