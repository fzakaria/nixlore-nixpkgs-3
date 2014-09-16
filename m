From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ant: missing dependency on JRE, needed at runtime
Date: Tue, 16 Sep 2014 09:56:54 +0000
Message-ID: <4105.c55720938@nixpkgs.nixlore.dev>
In-Reply-To: <4105@nixpkgs.nixlore.dev>
References: <4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4105#issuecomment-55720938
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Sep 16, 2014 at 4:38 AM, Shea Levy notifications@github.com wrote:

> I don't understand the reasoning in that commit. ant doesn't just manage
> java builds, it needs java to run. This is like not only failing to bundle
> gcc with make (which makes sense) but also failing to bundle glibc with
> make and finding it dynamically at runtime.
> 
> Agreed, ant should depend on jdk, and obviously the heavy binary part can
> be in a separate, wrapped, package.

The one thing I wonder about is if ant can build for a different JDK than
it is using itself?
