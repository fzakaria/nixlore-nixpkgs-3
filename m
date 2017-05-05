From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: fix gnome printing dialog crash
Date: Fri, 05 May 2017 14:56:37 +0000
Message-ID: <25518.c299487478@nixpkgs.nixlore.dev>
In-Reply-To: <25518@nixpkgs.nixlore.dev>
References: <25518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25518#issuecomment-299487478
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsetting `XDG_DATA_DIRS` should be enough to test this, I think.  Some DEs put lots of stuff on that path.

It's really strange that `wrapGapps` didn't prevent #25505 on master; I'm sorry to have meddled with this at the layer of the wrapper &ndash; I didn't notice these are attempted on the unwrapped firefox already.
