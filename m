From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip: "ImportError: No module named hpmudext"
Date: Mon, 28 Jan 2013 01:31:34 +0000
Message-ID: <279.c12765674@nixpkgs.nixlore.dev>
In-Reply-To: <279@nixpkgs.nixlore.dev>
References: <279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279#issuecomment-12765674
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to use makeWrapper to set PYTHONPATH for hp-setup to include the path to hpmudext and pythonDbus and you could also replace the /usr/bin/env python line with ${python}/bin/python in the prePatch phase. With a bit of luck, that's all you need.
