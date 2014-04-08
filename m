From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make glibc compilation more pure.
Date: Tue, 08 Apr 2014 10:03:56 +0000
Message-ID: <2131.c39831014@nixpkgs.nixlore.dev>
In-Reply-To: <2131@nixpkgs.nixlore.dev>
References: <2131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2131#issuecomment-39831014
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's trivial to abstract the bootstrapping tarball into a parameter (a little complication is the fact that it's all a single tarball). However, the C compiler constructed during bootstrapping isn't abstracted (we only bootstrap gcc). Another question is whether e.g. tcc is able to compile with the rest that we have in there, so that's the point where I meant changes might be necessary...
