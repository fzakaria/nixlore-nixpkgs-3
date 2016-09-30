From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Fri, 30 Sep 2016 11:15:02 +0000
Message-ID: <18185.c250719802@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-250719802
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be best to leave patchShebangs as is, and add a symlink for `python` in the `python3` derivation (and remove it from the `python2` derivation to allow simultaneous installations). This adds less complexity, matches how most distributions handle `/usr/bin/python`, and is something I've been using for a few months without any issues.
