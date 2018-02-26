From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kerberos_server: allow choosing MIT or Heimdal
Date: Mon, 26 Feb 2018 17:06:25 +0000
Message-ID: <31832.c368573904@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832#issuecomment-368573904
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm are there any specific changes you'd like me to make? Tests pass for me locally, and CI seems happy now.

As of 13e6a5c all user binaries (`kinit`, `kadmin`, etc) are installed with `krb5Full.dev`. This is a little counter-intuitive to me, especially since the commit only mentions moving headers. @vcunat as you are the author of that commit, should these binaries be moved to the default output?
