From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get glib, gtk+, harfbuzz and pango working on Darwin
Date: Tue, 06 May 2014 09:01:19 +0000
Message-ID: <2532.c42280342@nixpkgs.nixlore.dev>
In-Reply-To: <2532@nixpkgs.nixlore.dev>
References: <2532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2532#issuecomment-42280342
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something wrong around iconv + nixpkgs + darwin. Our `libiconvOrEmpty` (&friends) assumes that there's no libiconv without glibc, but to me it seems that darwin distributes one, which creates these collisions. However, I'm not sure if user is required to install something to have it (Xcode?) https://developer.apple.com/library/mac/documentation/Darwin/Reference/Manpages/man3/iconv.3.html
