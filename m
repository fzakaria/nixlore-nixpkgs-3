From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxwidgets fails to build on OSX
Date: Sun, 25 Dec 2016 16:43:15 +0000
Message-ID: <16066.c269129517@nixpkgs.nixlore.dev>
In-Reply-To: <16066@nixpkgs.nixlore.dev>
References: <16066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16066#issuecomment-269129517
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails when building 2.8 (default version) due to wxGTK being unable to find specific framework versions (10.6) of Carbon. The default go-to is to download the 10.6 Carbon version and pass the argument to the configure script. How should we go about fixing this?


I have a PR-ready version of the package which pulls in all appropriate frameworks (Carbon, Cocoa, CoreServices) listed here: https://github.com/NixOS/nixpkgs/pull/21410 .
