From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] openssl: 1.1.1d -> 1.1.1e
Date: Mon, 23 Mar 2020 10:52:45 +0000
Message-ID: <82793.c602520410@nixpkgs.nixlore.dev>
In-Reply-To: <82793@nixpkgs.nixlore.dev>
References: <82793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82793#issuecomment-602520410
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think a patch should be backported for 20.03. You may consider skipping the broken test in PyOpenSSL until the upstream fixes it, a lot of applications using OpenSSL likely assume errors won't happen anyway (and are using it indirectly anyway).

Sure, this probably will break something, but that seems acceptable to me.
