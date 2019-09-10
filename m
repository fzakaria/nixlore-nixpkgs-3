From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: fixing nc for version>=2.9
Date: Tue, 10 Sep 2019 16:12:58 +0000
Message-ID: <68387.c530010425@nixpkgs.nixlore.dev>
In-Reply-To: <68387@nixpkgs.nixlore.dev>
References: <68387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68387#issuecomment-530010425
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm left wondering, what was the actual cause here? Why did this work before without any special handling on our part? Note the generic builder does not, AFAICS, set any particular special directory to install the certs into, so I'm guessing it defaults to whatever `CMAKE_INSTALL_PREFIX` is specified as.
