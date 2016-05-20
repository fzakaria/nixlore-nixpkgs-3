From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: wrap mysqld with --basedir
Date: Fri, 20 May 2016 12:05:31 +0000
Message-ID: <15421.c220588423@nixpkgs.nixlore.dev>
In-Reply-To: <15421@nixpkgs.nixlore.dev>
References: <15421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15421#issuecomment-220588423
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that problem is unavoidable; if libs referred to `$out`, there's no point in splitting as both outputs would always have to be present. Note that this is/was a multiple-output derivation already.
