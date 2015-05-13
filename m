From: "Stpnbs" <Stpnbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: build wineStaging with 64bit support
Date: Wed, 13 May 2015 14:05:17 +0000
Message-ID: <7798.c101674228@nixpkgs.nixlore.dev>
In-Reply-To: <7798@nixpkgs.nixlore.dev>
References: <7798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7798#issuecomment-101674228
X-GitHub-Login: Stpnbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there.
I had the same issue and did fix it running tools/make_requests which will recreate the needed file : 
include/wine/server_protocol.h
from
server/protocols.def

For more details, your wineStaging patchinstall.sh should run this automatically. But if you passed --no-autoconf or if the script was unable to locate tools/make_requests you have to do it manually.

My 2cts, hope this help.
