From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: wrong asan dlib reference on darwin
Date: Sat, 10 Feb 2018 04:58:50 +0000
Message-ID: <29611.c364626432@nixpkgs.nixlore.dev>
In-Reply-To: <29611@nixpkgs.nixlore.dev>
References: <29611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29611#issuecomment-364626432
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw this with asan recently. I used `install_name_tool` to replace the link to the asan runtime since the one the executable had was wrong. It was pointing into `/nix/store/***-llvm-4.0.1-lib/....`, but the correct path for the required library is under `llvm-4.0.1` (nb. no `-lib`).
