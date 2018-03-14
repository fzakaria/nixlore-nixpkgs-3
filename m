From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update fontconfig and freetype
Date: Wed, 14 Mar 2018 17:11:08 +0000
Message-ID: <36371.c373101474@nixpkgs.nixlore.dev>
In-Reply-To: <36371@nixpkgs.nixlore.dev>
References: <36371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36371#issuecomment-373101474
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason was general avoidance of unnecessary build-time closure bloat.  Very many packages depend on fontconfig (transitively), so every addition might be noticeable on mass rebuilds &ndash; e.g. everything having to wait on some more packages before fontconfig build starts, and everything having to rebuild if gperf is updated.
