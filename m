From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brackets will not run
Date: Mon, 04 Mar 2019 04:37:41 +0000
Message-ID: <55810.c469115918@nixpkgs.nixlore.dev>
In-Reply-To: <55810@nixpkgs.nixlore.dev>
References: <55810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55810#issuecomment-469115918
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the time difference, it might be a bit difficult to find a time where we are both online but it basically boils down to:

1. find the relevant missing libraries (ldd on the binary is the easiest to get an overview)
2. find the corresponding derivation name in nixpkgs (in case of libxdamage it's ```xorg.libXdamage```)
3. add that to the ```bracketLibs``` list
4. build and see if it runs. If not, rinse and repeat until it does.
