From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python switch from gcc to cc cause distutils to fail compilation of C code
Date: Wed, 14 Jan 2015 19:46:37 +0000
Message-ID: <5655.c69978692@nixpkgs.nixlore.dev>
In-Reply-To: <5655@nixpkgs.nixlore.dev>
References: <5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5655#issuecomment-69978692
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's so obvious why this gcc -> cc is broken... build systems may want to tweak options based on the compiler being used, and even optimization flags. I think using "cc" instead of the real name of the compiler is bad design in our repository in general.
