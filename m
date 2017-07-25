From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vivaldi: add support for proprietary codecs
Date: Tue, 25 Jul 2017 12:36:36 +0000
Message-ID: <26842.c317723857@nixpkgs.nixlore.dev>
In-Reply-To: <26842@nixpkgs.nixlore.dev>
References: <26842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26842#issuecomment-317723857
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR. There's now an update script which will check the Vivaldi website for the current version and update both the `vivaldi` and `vivaldi-ffmpeg-codecs` packages. I removed the version check during the `vivaldi` build though. At the moment, Vivaldi uses Chromium version 59.0.3071.112, but there is no Chromium source tarball for that version. It's up to the maintainer to decide which Chromium version is best in that case. Currently, the previous version works fine.

I also included a (somewhat unrelated) patch for #27299.
