From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cscope cleanup
Date: Sun, 18 Sep 2016 12:11:48 +0000
Message-ID: <18684.c247844166@nixpkgs.nixlore.dev>
In-Reply-To: <18684@nixpkgs.nixlore.dev>
References: <18684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18684#issuecomment-247844166
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure whether your diagnosis is correct. Adding emacs to the build inputs ought to also add it to PATH within the build environment. If that were not the case, pretty much every build recipe would be broken.

If the build process is picking up stuff from the ambient environment, you're probably not using sandboxing, in which case purity is bound to suffer.
