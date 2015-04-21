From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Tue, 21 Apr 2015 19:11:10 +0000
Message-ID: <7446.c94909635@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-94909635
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tuesday, April 21, 2015 07:19:58 lethalman wrote:

> 1. All the packages would have non-optional config flags, like `{ ...,
>    fooSupport, .. }` 2. There must be a default nixpkgs config with
>    `fooSupport = true/false;`. That not only helps document config flags, but
>    also have a consistent choice across all packages by default. 3. Then
>    callPackage would first look into pkgs for feeding inputs, of course, and
>    then also config. The `newScope` calls would retain config.

Not a bad idea, although I'd go for tri-state flags. Imagine a package with a 
gtk- and qt-based gui, once of which is production-grade and another is 
experimental. It would be nice for package to provide sane defaults while 
letting purists get what they want/deserve :) Another example: package hides  
behind default=false flag a non-essential dependency which greatly increases 
build time/closure size or causes potential instability or vulnerabilities. I 
was under impression this is what gentoo does.

Also, while I didn't look at the code, you probably don't need to modify 
callPackage and instead in pkgsFun you can do a trivial pkgs // attrMap over 
the config argument which would translate fancy config definitions into plain 
absent/true/false flags.

If you don't get tired of this, you can also add meta.flags.$flag_name = 
$description support and provide a nice way to query this for users along with 
global flag descriptions.

But again, before you do this, you need to sort out the mess we have with the 
existing flags: come up with a naming scheme, fix the offending packages and only 
then it makes sense to add this global config handling and auto-generated 
documentation.
