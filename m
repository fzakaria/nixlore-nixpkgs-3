From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs-tools fails to build
Date: Wed, 29 Apr 2020 04:19:57 +0000
Message-ID: <86252.c620980652@nixpkgs.nixlore.dev>
In-Reply-To: <86252@nixpkgs.nixlore.dev>
References: <86252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86252#issuecomment-620980652
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be a result of the underlying filesystem. I can replicate the failing test by running `bcachefs format hi` where `hi` is an empty 1GB file. This fails when I'm on a ZFS mount, but when running this on tmpfs, I do not have the error.
