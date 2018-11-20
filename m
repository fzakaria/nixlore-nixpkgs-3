From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cantarell-fonts build broken (GNOME 3 dependency)
Date: Tue, 20 Nov 2018 22:25:40 +0000
Message-ID: <50855.c440451370@nixpkgs.nixlore.dev>
In-Reply-To: <50855@nixpkgs.nixlore.dev>
References: <50855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50855#issuecomment-440451370
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most packages that need its rules probably pick it up from `XDG_DATA_DIRS` where the share directory is added by `gobjectIntrospection` setup hook. `nautilus-sendto` and `cantarell-fonts` do not use that setup hook.
