From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QSql drivers missing
Date: Tue, 13 Aug 2019 16:39:50 +0000
Message-ID: <66547.c520911970@nixpkgs.nixlore.dev>
In-Reply-To: <66547@nixpkgs.nixlore.dev>
References: <66547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66547#issuecomment-520911970
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each QSql driver has external dependencies. The default set of drivers was determined by the needs of other packages in Nixpkgs. If you know what dependencies are necessary for the driver you want, you can add those dependencies to `qtbase`. If the closure size does not increase much, we may add them to Nixpkgs, otherwise you can add the dependencies to your local installation using [`overrideAttrs`](https://nixos.org/nixpkgs/manual/#sec-pkg-overrideAttrs).
