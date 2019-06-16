From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: CVE-2019-5435
Date: Sun, 16 Jun 2019 12:04:39 +0000
Message-ID: <63203.c502446238@nixpkgs.nixlore.dev>
In-Reply-To: <63203@nixpkgs.nixlore.dev>
References: <63203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63203#issuecomment-502446238
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir yes, indeed. However `fetchpatch` and `fetchurl` depends on _curl_, so using these will create a circular dependency. That's the reason I did add it manually in this case.

`infinite recursion encountered, at undefined position`
