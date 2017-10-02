From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow cannot find libcusolver.so.8.0
Date: Mon, 02 Oct 2017 12:42:24 +0000
Message-ID: <29798.c333522680@nixpkgs.nixlore.dev>
In-Reply-To: <29798@nixpkgs.nixlore.dev>
References: <29798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29798#issuecomment-333522680
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Yes, this works. But note that because cudnn is an intermediate dependency, then cudnn itself must depend on the unsplit package (otherwise there is a collision).
