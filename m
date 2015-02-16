From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mesa updates! 10.2.9 -> 10.4.4
Date: Mon, 16 Feb 2015 18:01:35 +0000
Message-ID: <6367.c74548861@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367#issuecomment-74548861
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The argument being made in the mesa commit is that egl drivers are mesa exclusive and should be used anywhere else if I'm reading it right. What's the point of taking them out?

BTW, it seems like a large part of the problem came from mesa expecting to be told about LLVM being built without (C++) RTTI through `llvm-config --cxxflags` by it containing `--fno-rtti` which was NOT the case.
