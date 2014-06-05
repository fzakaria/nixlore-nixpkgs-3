From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python build support scripts uses bash 4 features, but stdenvNative may lack bash 4
Date: Thu, 05 Jun 2014 18:53:53 +0000
Message-ID: <2835.c45259408@nixpkgs.nixlore.dev>
In-Reply-To: <2835@nixpkgs.nixlore.dev>
References: <2835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2835#issuecomment-45259408
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bash has had arrays since v2: http://www.tldp.org/LDP/abs/html/bashver2.html

now if the nativeenv has something other than bash at /bin/sh, that may be a different issue and a bug. All shell scripts should use `#!@shell@`.
