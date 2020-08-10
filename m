From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libindicator: Fix indicator path
Date: Mon, 10 Aug 2020 11:34:25 +0000
Message-ID: <79832.c671303303@nixpkgs.nixlore.dev>
In-Reply-To: <79832@nixpkgs.nixlore.dev>
References: <79832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79832#issuecomment-671303303
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not like this method since it is inconsistent with how we use other `foodir` pkg-config variables. We typically use it for in-package target paths, not global installation paths – the projects that install stuff to `foodir` usually outnumber projects that try to read from there (though for ancient libs like this one either might be hard to come by).

For that reason, this should be handled in the individual consumers like `mate-indicator-applet` in my opinion.
