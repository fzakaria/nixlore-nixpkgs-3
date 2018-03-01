From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 17:36:36 +0000
Message-ID: <36142.c369669165@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369669165
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I thought I'd see if the "fixed" thing was resolved in latest git, but doesn't look like it.

Here's what I ended up with anyway in case it's useful: https://github.com/dtzWill/nixpkgs/commit/884a92bbabed544aad8b2b4575a6167d5ba6ea74

I disabled its creation of "hicolor links" since a)it was trying to use /usr, and b)seems like wrong behavior although I could be mistaken.  Patching the script to use $out instead of /usr resulted in problems generating cache for it...
