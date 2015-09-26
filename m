From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: fix tarball on Darwin
Date: Sat, 26 Sep 2015 07:28:55 +0000
Message-ID: <10069.c143406399@nixpkgs.nixlore.dev>
In-Reply-To: <10069@nixpkgs.nixlore.dev>
References: <10069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10069#issuecomment-143406399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might not be a good idea. I suspect darwin people rely on similar attributes to be `null`, so they can be passed to `buildInputs` regardless of platform and really get in there only on linux. There were also those `*OrEmpty` and `*OrNull` idioms; I'm not sure what's best.
