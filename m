From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf depends on shared-mime-info
Date: Sat, 09 Mar 2019 13:18:34 +0000
Message-ID: <39493.c471176279@nixpkgs.nixlore.dev>
In-Reply-To: <39493@nixpkgs.nixlore.dev>
References: <39493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39493#issuecomment-471176279
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with the third point is a circular dependency. `glib` would depend on `s-m-i`, which already depends on `glib`. Why cannot upstreams be less lazy and split data from utilities like, for example, osinfo did in 1.0. Or build systems could allow to install project components to different prefixes (I guess this did not make sense with FHS).
