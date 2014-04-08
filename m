From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make glibc compilation more pure.
Date: Tue, 08 Apr 2014 06:53:12 +0000
Message-ID: <2131.c39816960@nixpkgs.nixlore.dev>
In-Reply-To: <2131@nixpkgs.nixlore.dev>
References: <2131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2131#issuecomment-39816960
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are probably aware of this lecture.

Yes :-) that's exactly what I recalled when you mentioned security.

It makes sense, but bringing it to practice seems much harder. Recent versions of some packages (like gcc, etc.) apparently only compile when you have certain versions/features. And we still want the bootstrap process to be relatively fast, so it doesn't take half a day to get a new stdenv after we update something. I already thought about having a bootstrapping framework that would iterate the build process automatically, and would check for fix-pointedness afterwards...
