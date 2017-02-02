From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: collisions with backports namespace package
Date: Thu, 02 Feb 2017 09:54:13 +0000
Message-ID: <22319.c276913527@nixpkgs.nixlore.dev>
In-Reply-To: <22319@nixpkgs.nixlore.dev>
References: <22319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22319#issuecomment-276913527
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, you're right. 

I don't see any other solution than using `python.buildEnv.override` and passing `ignoreCollisions = true;`.
What we're seeing here is exactly the reason PEP 420 exists.
