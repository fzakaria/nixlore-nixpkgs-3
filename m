From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd.sh: Fix extracting initrd as non-root user
Date: Thu, 05 Dec 2013 02:08:22 +0000
Message-ID: <1326.c29865825@nixpkgs.nixlore.dev>
In-Reply-To: <1326@nixpkgs.nixlore.dev>
References: <1326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1326#issuecomment-29865825
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the kernel cpio extractor is very simple and doesn't support extracting files unless their parent directories already exist.
