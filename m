From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home directory for user root on Hydra/Linux seems to be /build
Date: Fri, 15 Sep 2017 22:41:09 +0000
Message-ID: <29443.c329920129@nixpkgs.nixlore.dev>
In-Reply-To: <29443@nixpkgs.nixlore.dev>
References: <29443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29443#issuecomment-329920129
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @vcunat as this is the same problem as in https://github.com/NixOS/nixpkgs/pull/11327#issuecomment-161678850 even though the error output changed a bit because of the different versions of dmd/phobos or more likely changes in the Hydra settings or sandbox changes.

Back then it was

core.exception.AssertError@std/path.d(3954): ~root

and now it is

core.exception.AssertError@std/path.d(3083): /build
