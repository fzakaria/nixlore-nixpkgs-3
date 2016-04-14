From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A sensible config.cache in our stdenv to speed up autoconf builds?
Date: Thu, 14 Apr 2016 11:28:25 +0000
Message-ID: <14586.c209889072@nixpkgs.nixlore.dev>
In-Reply-To: <14586@nixpkgs.nixlore.dev>
References: <14586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14586#issuecomment-209889072
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, even all of what you list should be constant for a particular stdenv. We could
- find out what tests are often used,
- look them over manually and scratch any that might cause problems (when adding build inputs or flags or env vars),
- create our configure.ac with that list and use it to generate our cache for a stdenv,
- ensure this cache is used by default during configurePhase.
