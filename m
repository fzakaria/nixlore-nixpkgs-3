From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager needs dconf as runtime dependencie to store settings
Date: Tue, 25 Dec 2018 03:11:04 +0000
Message-ID: <52777.c449793521@nixpkgs.nixlore.dev>
In-Reply-To: <52777@nixpkgs.nixlore.dev>
References: <52777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52777#issuecomment-449793521
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not convinced. In some way, dconf for sure is a service. But, `virtmanager` is a program, not a service. And it does not fully work when it is missing the `dconf-service` executable (which besides acting as a service also is a plain executable). So, if one program (read executable) depends on another executable to fully work, whats wrong with just providing it (the other) as a runtime dependency?
