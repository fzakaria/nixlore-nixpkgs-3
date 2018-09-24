From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podofo: fix library linkage on Darwin
Date: Mon, 24 Sep 2018 19:00:12 +0000
Message-ID: <47214.c424087248@nixpkgs.nixlore.dev>
In-Reply-To: <47214@nixpkgs.nixlore.dev>
References: <47214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47214#issuecomment-424087248
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dylib only receives its correct install_name when it is installed. The binaries are built before that, where the install_name of the library was still containing only the filename without any path information. At least that’s what happens when I observed the build. I am not a cmake expert, though.

I guess it works fine when you only build a library and then another project links against that library. But doing both in the same cmake build appears not to work properly.
