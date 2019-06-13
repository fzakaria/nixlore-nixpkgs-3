From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: re-enable demos
Date: Thu, 13 Jun 2019 19:54:38 +0000
Message-ID: <63060.c501855209@nixpkgs.nixlore.dev>
In-Reply-To: <63060@nixpkgs.nixlore.dev>
References: <63060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63060#issuecomment-501855209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it is more predictable if there are no unwrapped packages. Users will get confused why the unwrapped package does not work.

I think the best solution for now is to add the schemas manually by `wrapProgram`, in the future we should decompose `wrapGAppsHook`.
