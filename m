From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Thu, 16 Apr 2020 12:54:21 +0000
Message-ID: <85103.c614634309@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-614634309
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot use the variable that is exported as identifier for packages that need to be included in the wrapping. Consider again Python. @timokau already hinted at versioning (of `PYTHONPATH` for major Python version). I briefly mentioned that packages should identify they are Python packages. 

The thing is, packages should only be mixed together when they are built/made for the exact Python version. This is to ensure we do not risk major/minor mixing but also ABI incompatibilities. Packages are not necessarily in the same package set, thus not necessarily built with the same versions.

An environment variable by itself is not an adequate identifier to say "whichever package also declares this env var will work fine together". I am quite sure this issue also exists with Qt/Gtk. Versioned env vars *partially* resolve this issue.

So, looking back, we have two problems here:
1. identify which packages can be "grouped" together
2. create the wrappers

For 2) to give a good result 1) needs to be taken care of as well. It's an orthogonal problem, however, but it needs to be done as well. 1) is typically a matter of calling your builders with the correct parameters and to make that easier we put certain packages in package sets. However, when composing environments more needs to be done to filter the packages to be composed into "compatible" sets.

Now, it may sound like I make it more difficult than it is, but you'll see you will run into these issues.
