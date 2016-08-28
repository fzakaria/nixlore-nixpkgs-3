From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 3.8.0 -> 3.9.0
Date: Sun, 28 Aug 2016 06:25:56 +0000
Message-ID: <18007.c242958884@nixpkgs.nixlore.dev>
In-Reply-To: <18007@nixpkgs.nixlore.dev>
References: <18007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18007#issuecomment-242958884
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the RTTI problem happens because we do enable RTTI in _LLVM_ (since #8289), but we do not enable it in _clang_.  So lldb just looks at llvm, sees that it is built with RTTI, and assumes clang has RTTI as well...
