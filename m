From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio equalizer "qpaeq" has missing run-time dependencies
Date: Mon, 23 Dec 2019 22:04:41 +0000
Message-ID: <8384.c568592308@nixpkgs.nixlore.dev>
In-Reply-To: <8384@nixpkgs.nixlore.dev>
References: <8384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8384#issuecomment-568592308
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a pr to fix the binary: https://github.com/NixOS/nixpkgs/pull/76321

It adds qpaeq as a separate package, since it depends on qt5 and I don't know if making qt5 a dependency of pulseaudio might be just a bit too much (also would require calling pulseaudio's package file using qt5.callPackage which might have unintended consequences)
