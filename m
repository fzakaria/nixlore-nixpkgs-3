From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python: autogenerate PyPI source data (2)
Date: Wed, 11 May 2016 11:33:15 +0000
Message-ID: <15007.c218433565@nixpkgs.nixlore.dev>
In-Reply-To: <15007@nixpkgs.nixlore.dev>
References: <15007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15007#issuecomment-218433565
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm the script only keeps urls to source archives, not wheels. I can also keep the urls to wheels, but that would increase the size of the JSON again. Or, I keep only urls to wheels in case urls to source archives are not included. That's an easy change to include in the script and `buildPyPIPackage`.

Autodetection is then straight forward: first check if the JSON has source, if not, wheel, also not, fail.
