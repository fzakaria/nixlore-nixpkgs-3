From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] CD/DVD writing improvements
Date: Sat, 23 Apr 2016 01:19:36 +0000
Message-ID: <14871.c213643620@nixpkgs.nixlore.dev>
In-Reply-To: <14871@nixpkgs.nixlore.dev>
References: <14871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14871#issuecomment-213643620
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is v2:
1. Add `libburn` and `libisofs` and use them for burning operations in `brasero`.
2. Relax restrictions on `cdrtools` (according to Wikipedia, building from source is widely accepted as legal).
3. Move dependency on `cdrtools` inside a wrapper for `k3b` and `brasero`.

`dvd-slideshow` doesn't support `cdrkit`, so I left it out (it's a Bash script anyway, so no long building times).
