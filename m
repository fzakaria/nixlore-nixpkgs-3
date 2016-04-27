From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Use symlinkJoin for wrappers
Date: Wed, 27 Apr 2016 12:24:16 +0000
Message-ID: <15002.c215065914@nixpkgs.nixlore.dev>
In-Reply-To: <15002@nixpkgs.nixlore.dev>
References: <15002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15002#issuecomment-215065914
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. You can always hack around it, e.g. only create empty dirs in that `runCommand`, but `symlinkJoin` is probably a nicer way for such cases.

A couple months ago I also needed to convert symlinks to directories for a service that was locating configuration relative to detected executable location.
