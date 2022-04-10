From: "zwizwa" <zwizwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: link libXcursor when using lucid toolkit
Date: Sun, 10 Apr 2022 13:01:10 +0000
Message-ID: <54916.c1094268838@nixpkgs.nixlore.dev>
In-Reply-To: <54916@nixpkgs.nixlore.dev>
References: <54916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54916#issuecomment-1094268838
X-GitHub-Login: zwizwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

{ toolkit = "lucid" } is broken in e.g. yesterday's unstable 29abf698b384258b540e39a86b53ea980495ac4c on Linux

the issue seems to be that patchelf is trying to patch the wrapper instead of the elf, and errors out with "patchelf: not an ELF executable"

i don't understand it enough to fix it properly other than adding another hack to make it point to the renamed ELF (why is this suddenly a problem? where does the wrapping actually happen?)

removing the patchelf hack makes it compile again without the Xcursor lib linked in, see:

https://github.com/zwizwa/nixpkgs/commit/9c92b3504bae26aa18102df8ba8d5e6695e7161e
