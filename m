From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [NOMERGE] llvm: fix cross-compilation, alternative approach
Date: Fri, 18 May 2018 10:52:21 +0000
Message-ID: <40711.c390171013@nixpkgs.nixlore.dev>
In-Reply-To: <40711@nixpkgs.nixlore.dev>
References: <40711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40711#issuecomment-390171013
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cc #25477)

I don't think so? Not sure what setting this is "supposed" to be interpreted as anyway, for example: https://gitlab.kitware.com/cmake/cmake/issues/17653 .

Basically it appears to be true when explicitly set to true (as we do here) or when CMAKE_SYSTEM_NAME was set directly or indirectly.

Perhaps it's best to just avoid bothering with it at all?
